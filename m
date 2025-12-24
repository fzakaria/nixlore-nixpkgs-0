From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dysk: 3.5.0 -> 3.6.0b
Date: Wed, 24 Dec 2025 05:17:36 +0000
Message-ID: <473664.rc2644821435@nixpkgs.nixlore.dev>
In-Reply-To: <473664.patch.b85bd36052f0@nixpkgs.nixlore.dev>
References: <473664@nixpkgs.nixlore.dev> <473664.patch.b85bd36052f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473664#discussion_r2644821435
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dysk/package.nix b/pkgs/by-name/dy/dysk/package.nix
> @@ -7,16 +7,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "dysk";
> -  version = "3.5.0";
> +  version = "3.6.0";

Version Update has a known issue of reflecting 3.5.0 instead of 3.6.0:
- https://github.com/Canop/dysk/issues/110
