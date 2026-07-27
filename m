From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.44.0 -> 0.45.0
Date: Mon, 27 Jul 2026 14:38:55 +0000
Message-ID: <545669.rc3658189760@nixpkgs.nixlore.dev>
In-Reply-To: <545669.rc3650759967@nixpkgs.nixlore.dev>
References: <545669@nixpkgs.nixlore.dev> <545669.rc3650759967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545669#discussion_r3658189760
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -54,13 +54,13 @@ in
>  melpaBuild (finalAttrs: {
>    pname = "ghostel";
>  
> -  version = "0.44.0";
> +  version = "0.45.0";

While we are at it, [vendoring][1] a libghostty is really frowned upon.  As a distribution, we should patch ghostel to reuse the already packaged libghostty or ghostty if possible.

[1]: https://github.com/dakra/ghostel/blob/cba5fa4c0d1913eef77bcea5bab2555536adf53f/build.zig.zon#L7-L11
