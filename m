From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: enable strictDeps
Date: Mon, 08 Jun 2026 03:30:29 +0000
Message-ID: <529355.rc3370678815@nixpkgs.nixlore.dev>
In-Reply-To: <529355.rc3370638176@nixpkgs.nixlore.dev>
References: <529355@nixpkgs.nixlore.dev> <529355.rc3370638176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529355#discussion_r3370678815
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -238,6 +238,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ""
>    ];
>  
> +  strictDeps = true;

I’ve updated #528753 and placed `__structuredAttrs = true;` just above `env`, as suggested.
