From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: move to pkgs/by-name, update
Date: Thu, 04 Sep 2025 09:45:33 +0000
Message-ID: <440085.rc2321465016@nixpkgs.nixlore.dev>
In-Reply-To: <440085.patch.ff737fedfc41@nixpkgs.nixlore.dev>
References: <440085@nixpkgs.nixlore.dev> <440085.patch.ff737fedfc41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440085#discussion_r2321465016
X-GitHub-Login: qweered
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

Should we make with-gce true by default and remove package from here?
