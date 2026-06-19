From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] templ: 0.3.1001 -> 0.3.1020
Date: Fri, 19 Jun 2026 09:59:23 +0000
Message-ID: <529562.rc3441704173@nixpkgs.nixlore.dev>
In-Reply-To: <529562.patch.56aba862e425@nixpkgs.nixlore.dev>
References: <529562@nixpkgs.nixlore.dev> <529562.patch.56aba862e425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529562#discussion_r3441704173
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
> @@ -20,17 +19,13 @@ buildGoModule (finalAttrs: {
> [...]
>    excludedPackages = [
>      "internal/e2e"
>      "internal/integration"
>    ];
>  
>    preBuild = ''
> -    templ generate
> +    go tool templ generate

Noob question: what's the pros and cons of both approaches?
