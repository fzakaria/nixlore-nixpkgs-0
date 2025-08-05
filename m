From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payloadsallthethings: 3.0 -> 4.2 (2025.1), render using mkdocs
Date: Tue, 05 Aug 2025 14:49:07 +0000
Message-ID: <431002.rc2254593302@nixpkgs.nixlore.dev>
In-Reply-To: <431002.rc2252828317@nixpkgs.nixlore.dev>
References: <431002@nixpkgs.nixlore.dev> <431002.rc2252828317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431002#discussion_r2254593302
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payloadsallthethings/package.nix b/pkgs/by-name/pa/payloadsallthethings/package.nix
> @@ -2,32 +2,66 @@
> [...]
> -
> +let
> +  inherit (python3Packages) mkdocs mkdocs-material pymdown-extensions;
> +in
>  stdenvNoCC.mkDerivation {
>    pname = "payloadsallthethings";
> -  version = "3.0-unstable-2024-01-21";
> +  version = "2025.1";

don't know. I think 2025.1 is the better fit, we need the 4.2 for the tag
https://github.com/user-attachments/assets/0a62e09b-5ab2-441a-b5ee-0b573b866e99
