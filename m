From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.{all-the-icons, nerd-icons}: add font dependency
Date: Mon, 19 Oct 2026 18:38:59 +0000
Message-ID: <576050.rc4317455846@nixpkgs.nixlore.dev>
In-Reply-To: <576050.patch.ba81fa3ac8e2@nixpkgs.nixlore.dev>
References: <576050@nixpkgs.nixlore.dev> <576050.patch.ba81fa3ac8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576050#discussion_r4317455846
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -135,6 +135,8 @@ let
>              '';
>            });
>  
> +          all-the-icons = addPackageRequires super.all-the-icons [ pkgs.emacs-all-the-icons-fonts ];

Could you move this line after "# keep-sorted start"?  New items should be added there and CI will keep them sorted.
