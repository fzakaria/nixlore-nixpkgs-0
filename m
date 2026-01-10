From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] keycloak: add plugin, updates, and support for Unix socket auth
Date: Sat, 10 Jan 2026 21:27:22 +0000
Message-ID: <472219.rc2678995052@nixpkgs.nixlore.dev>
In-Reply-To: <472219.patch.7b6ad04342f3@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev> <472219.patch.7b6ad04342f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219#discussion_r2678995052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix b/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
> @@ -3,31 +3,33 @@
> [...]
> +  version = "kc25_0_4";
>  
>    src = fetchFromGitHub {
>      owner = "justin-stephenson";
>      repo = "scim-keycloak-user-storage-spi";
> -    rev = "6c59915836d9a559983326bbb87f895324bb75e4";
> -    hash = "sha256-BSso9lU542Aroxu0RIX6NARc10lGZ04A/WIWOVtdxHw=";
> +    rev = version;

```suggestion
    tag = version;
```
