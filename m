From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: enable strictDeps
Date: Mon, 08 Jun 2026 03:25:33 +0000
Message-ID: <529355.rc3370668481@nixpkgs.nixlore.dev>
In-Reply-To: <529355.rc3370638176@nixpkgs.nixlore.dev>
References: <529355@nixpkgs.nixlore.dev> <529355.rc3370638176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529355#discussion_r3370668481
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -238,6 +238,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ""
>    ];
>  
> +  strictDeps = true;

I am not aware of a placement convention and I do not have an impression that they should be / usually are placed together.

Personally, I would put `__structuredAttrs` near `env` since they are related.
