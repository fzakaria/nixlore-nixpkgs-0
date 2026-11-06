From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.15.13 -> 1.15.16
Date: Fri, 06 Nov 2026 21:49:29 +0000
Message-ID: <584169.rc4497988170@nixpkgs.nixlore.dev>
In-Reply-To: <584169.patch.19375cd0259c@nixpkgs.nixlore.dev>
References: <584169@nixpkgs.nixlore.dev> <584169.patch.19375cd0259c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584169#discussion_r4497988170
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -22,32 +22,23 @@ let
> [...]
> -      --replace-fail '"@types/react": "18.3.1"' '"@types/react": "19.1.0"'
> -  '';
> -
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs)
>        pname
>        src
> -      patches

not 100% sure here vs. keeping the inherit and just setting `patches = []; postPatch = '';` so it's not forgotten when either is reintroduced in the future
