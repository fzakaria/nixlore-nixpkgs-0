From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zaparoo: 2.23.0 -> 2.23.1
Date: Wed, 25 Nov 2026 17:03:14 +0000
Message-ID: <592939.rc4698170929@nixpkgs.nixlore.dev>
In-Reply-To: <592939.patch.3ca0afd45e2d@nixpkgs.nixlore.dev>
References: <592939@nixpkgs.nixlore.dev> <592939.patch.3ca0afd45e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592939#discussion_r4698170929
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zaparoo/package.nix b/pkgs/by-name/za/zaparoo/package.nix
> @@ -17,21 +17,16 @@
> [...]
>      repo = "zaparoo-core";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-hcHnOK9XkWBWfteOnGHN9Axrys+Ccmzk1uFUkd0Dvog=";
> +    hash = "sha256-CRsN1H63IdrukVtGWGefjOfLOqCcTEaey7w2QBlulBs=";
>    };
>  
>    patches = [
> -    # Report the install as managed by a package manager, so it doesn't offer to replace itself

This version already includes my patch (https://github.com/ZaparooProject/zaparoo-core/releases/tag/v2.23.1) so that is correct, though this change by the bot leaves an empty `patches = [ ];` behind.
