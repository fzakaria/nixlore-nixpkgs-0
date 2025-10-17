From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] treewide: fix composer hashes that were broken by composer update
Date: Fri, 17 Oct 2025 17:07:44 +0000
Message-ID: <452933.rc2440636404@nixpkgs.nixlore.dev>
In-Reply-To: <452933.patch.9120cb1f396e@nixpkgs.nixlore.dev>
References: <452933@nixpkgs.nixlore.dev> <452933.patch.9120cb1f396e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452933#discussion_r2440636404
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baikal/package.nix b/pkgs/by-name/ba/baikal/package.nix
> @@ -21,5 +21,7 @@ php.buildComposerProject2 (finalAttrs: {
>      homepage = "https://sabre.io/baikal/";
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ wrvsrx ];
> +    # vendorHash non-reproducible
> +    broken = true;

I'll investigate this one, just out of curiosity.
