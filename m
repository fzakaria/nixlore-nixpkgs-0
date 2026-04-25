From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: update patches for tree-sitter 0.26 compatibility
Date: Sat, 25 Apr 2026 07:08:15 +0000
Message-ID: <513084.rc3141628406@nixpkgs.nixlore.dev>
In-Reply-To: <513084.rc3139013288@nixpkgs.nixlore.dev>
References: <513084@nixpkgs.nixlore.dev> <513084.rc3139013288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513084#discussion_r3141628406
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -252,13 +252,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      pkg-config
> -  ]
> -  ++ lib.optionals (variant == "macport") [
>      texinfo
>    ]
>    ++ lib.optionals srcRepo [
>      autoreconfHook
> -    texinfo

@jian-lin, did you see my previous comments?
