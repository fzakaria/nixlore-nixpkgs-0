From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: 1.34.3 -> 1.35.0; vaultwarden.webvault: 2025.7.0.0 -> 2025.12.0
Date: Mon, 29 Dec 2025 12:30:17 +0000
Message-ID: <474836.rc2650871068@nixpkgs.nixlore.dev>
In-Reply-To: <474836.rc2650495249@nixpkgs.nixlore.dev>
References: <474836@nixpkgs.nixlore.dev> <474836.rc2650495249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474836#discussion_r2650871068
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -9,16 +9,16 @@
> [...]
> +  version = "2025.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "vaultwarden";
>      repo = "vw_web_builds";
> -    tag = "v${version}";
> -    hash = "sha256-CnVOi4xE0+VFTm0yI4++MBv8w0vgtsRE5E2RwsLojMI=";
> +    rev = "v${version}";

I've updated the update.nix, so that it now supports tags instead of using the branch (or the rev).
