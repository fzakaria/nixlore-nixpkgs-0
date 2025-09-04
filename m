From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: move to pkgs/by-name, update
Date: Thu, 04 Sep 2025 11:05:43 +0000
Message-ID: <440085.rc2321669537@nixpkgs.nixlore.dev>
In-Reply-To: <440085.rc2321465016@nixpkgs.nixlore.dev>
References: <440085@nixpkgs.nixlore.dev> <440085.rc2321465016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440085#discussion_r2321669537
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3019,11 +3019,7 @@ with pkgs;
>      isStereo = true;
>    };
>  
> -  google-cloud-sdk = callPackage ../tools/admin/google-cloud-sdk {
> -    python3 = python312;
> -  };
>    google-cloud-sdk-gce = google-cloud-sdk.override {
> -    python3 = python312;

I don't think so, based on this comment: https://github.com/NixOS/nixpkgs/pull/440085/files#diff-ffe2510d57a39bb1b1b83401822325d6db00147e3f8e13ad7df5327f395775d2L1
