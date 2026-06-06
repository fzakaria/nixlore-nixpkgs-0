From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Sat, 06 Jun 2026 10:43:01 +0000
Message-ID: <528753.rc3367158944@nixpkgs.nixlore.dev>
In-Reply-To: <528753.rc3367148987@nixpkgs.nixlore.dev>
References: <528753@nixpkgs.nixlore.dev> <528753.rc3367148987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753#discussion_r3367158944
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
> +  __strictDeps = true;

My error typing `__strictDeps` instead of `strictDeps` has invalidated my test run, trying again…
