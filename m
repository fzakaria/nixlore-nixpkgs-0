From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Sun, 23 Aug 2026 18:59:28 +0000
Message-ID: <537338.rc3839328733@nixpkgs.nixlore.dev>
In-Reply-To: <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev> <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#discussion_r3839328733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -319,15 +361,15 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
>        helpOutput="$("$out/bin/koboldcpp" --help)"
>        echo "$helpOutput" | grep -F -- '--usecuda'
>        echo "$helpOutput" | grep -F -- '--usevulkan'
>        echo "$helpOutput" | grep -F -- '--gpulayers'
>      ''
>  
> -    # Check packaged runtime resources and the standalone JSON converter.
> +    # Check packaged runtime resources and the standalone JSON converter

Please do the fixups to the comment lines here in the commit that added them.
