From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dysk: 3.5.0 -> 3.6.0b
Date: Wed, 24 Dec 2025 06:16:54 +0000
Message-ID: <473664.rc2644898354@nixpkgs.nixlore.dev>
In-Reply-To: <473664.rc2644821435@nixpkgs.nixlore.dev>
References: <473664@nixpkgs.nixlore.dev> <473664.rc2644821435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473664#discussion_r2644898354
X-GitHub-Login: osbm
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

I can make a replacement PR with a postPatch that updates that string manually. Or i can make a PR that fixes this after this one gets merged. What do you think?
