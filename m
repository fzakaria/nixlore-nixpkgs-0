From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl, curlFull, curlWithGnuTls: move to pkgs/by-name; curlFull: include c-ares support
Date: Mon, 10 Aug 2026 11:13:08 +0000
Message-ID: <550289.rc3748945951@nixpkgs.nixlore.dev>
In-Reply-To: <550289.patch.96f201d32b4b@nixpkgs.nixlore.dev>
References: <550289@nixpkgs.nixlore.dev> <550289.patch.96f201d32b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550289#discussion_r3748945951
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1909,6 +1901,14 @@ with pkgs;
>      brotliSupport = true;
>    };
>  
> +  curl-full = curl.override {

This name is inconsistent with e.g `curlWithGnuTls`, and many other attributes in Nixpkgs that use camelCase...
