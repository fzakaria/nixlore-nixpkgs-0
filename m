From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osmium-tool:_1.18.0_=E2=86=92_1.19.0?=
Date: Sun, 15 Feb 2026 21:32:57 +0000
Message-ID: <490764.rc2809986718@nixpkgs.nixlore.dev>
In-Reply-To: <490764.rc2809770132@nixpkgs.nixlore.dev>
References: <490764@nixpkgs.nixlore.dev> <490764.rc2809770132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490764#discussion_r2809986718
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmium-tool/package.nix b/pkgs/by-name/os/osmium-tool/package.nix
> @@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  preCheck = ''
> +    export OSMIUM_PAGER=cat
> +  '';

(Just tried it. For me, the `nix build --no-link .#osmium-tool` hangs without this change.)
