From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] keycloak: switch to finalAttrs pattern
Date: Sun, 31 Aug 2025 17:26:32 +0000
Message-ID: <438721.rc2312557489@nixpkgs.nixlore.dev>
In-Reply-To: <438721.rc2312553658@nixpkgs.nixlore.dev>
References: <438721@nixpkgs.nixlore.dev> <438721.rc2312553658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438721#discussion_r2312557489
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
> @@ -22,17 +22,17 @@ let
> [...]
>    pname = "keycloak";
>    version = "26.2.5";
>  
>    src = fetchzip {
> -    url = "https://github.com/keycloak/keycloak/releases/download/${version}/keycloak-${version}.zip";
> -    hash = "sha256-yXbHdznZlrz4T2+154cM+eAmPO/TR5kRCVVi26H66ok=";
> +    url = "https://github.com/keycloak/keycloak/releases/download/${finalAttrs.version}/keycloak-${finalAttrs.version}.zip";
> +    hash = "sha256-M3YbS/aK9y4N2kZrm1wNT1ZaWAaUwaRn9QQ8fMdOV5g=";

It should not have changed, I must have screwed up my conflict resolution. Thank you for catching this!
