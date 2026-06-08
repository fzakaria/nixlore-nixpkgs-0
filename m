From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Mon, 08 Jun 2026 02:27:09 +0000
Message-ID: <528753.rc3370552015@nixpkgs.nixlore.dev>
In-Reply-To: <528753.rc3370542792@nixpkgs.nixlore.dev>
References: <528753@nixpkgs.nixlore.dev> <528753.rc3370542792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753#discussion_r3370552015
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -488,6 +488,9 @@ stdenv.mkDerivation (finalAttrs: {
>      };
>    };
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;

Nice catch! I’ll rework this to only add `__structuredAttrs = true;` or feel free to add a commit there with it, if it's faster.
