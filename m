From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] keycloak: add plugin, updates, and support for Unix socket auth
Date: Sat, 10 Jan 2026 21:26:28 +0000
Message-ID: <472219.rc2678994486@nixpkgs.nixlore.dev>
In-Reply-To: <472219.patch.3d00fdf5d729@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev> <472219.patch.3d00fdf5d729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219#discussion_r2678994486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
> @@ -1,32 +1,44 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/wadahiro/keycloak-discord/releases/download/v${version}/keycloak-discord-${version}.jar";
> -    hash = "sha256-radvUu2a6t0lbo5f/ADqy7+I/ONXB7/8pk2d1BtYzQA=";
> +  src = fetchFromGitHub {
> +    owner = "wadahiro";
> +    repo = "keycloak-discord";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
