From: "judaew" <judaew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.custom-css: init at unstable-2026-09-14
Date: Mon, 02 Nov 2026 11:19:31 +0000
Message-ID: <581608.rc4441738247@nixpkgs.nixlore.dev>
In-Reply-To: <581608.rc4439004530@nixpkgs.nixlore.dev>
References: <581608@nixpkgs.nixlore.dev> <581608.rc4439004530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581608#discussion_r4441738247
X-GitHub-Login: judaew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "dd980c8494bc4244eaff11bef3e2e62ca7aef5f2";
> +    hash = "sha256-FiWdj++QK9Bov9gfe7KQH8wcD0xctaJzYb43/1XhFj0=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ gtk3 ];
> +
> +  env.EMACS_INCLUDE_DIR = "${emacs}/include";

When writing package.nix custom-css, I looked at ghostel:

https://github.com/NixOS/nixpkgs/blob/9bb52223f4f6a0cc606fd0852d8784f896c137d5/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix#L36

I checked the Makefile in ghostel; that line likely isn't used there either.
