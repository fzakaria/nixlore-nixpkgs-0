From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Thu, 31 Jul 2025 14:34:15 +0000
Message-ID: <428377.rc2245581910@nixpkgs.nixlore.dev>
In-Reply-To: <428377.rc2231696674@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev> <428377.rc2231696674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#discussion_r2245581910
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -21,6 +24,7 @@ lib.makeOverridable (
>      sparseCheckout ? [ ],
>      githubBase ? "github.com",
>      varPrefix ? null,
> +    archiveReproducibilityWorkaround ? false,

Yeah, it felt very dirty when I started implementing it (and still does a bit), so I wanted to make sure people are scared away from using it unless absolutely necessary. But I guess we call it ~proper~ an implementation of `export-subst`, yeah... I'll rename it as you suggest.
