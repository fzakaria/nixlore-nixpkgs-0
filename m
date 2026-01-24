From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.consult: fix consult-flymake issue
Date: Sat, 24 Jan 2026 18:45:32 +0000
Message-ID: <482703.rc2724485616@nixpkgs.nixlore.dev>
In-Reply-To: <482703.patch.33be3797be50@nixpkgs.nixlore.dev>
References: <482703@nixpkgs.nixlore.dev> <482703.patch.33be3797be50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482703#discussion_r2724485616
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
> @@ -76,6 +76,9 @@ in
>  
>    cl-print = null; # builtin
>  
> +  # missing optional dependencies https://github.com/minad/consult/issues/1231

This issue is not the same as "missing optional dependencies".  I just created an issue for it in https://github.com/NixOS/nixpkgs/issues/483425.  Could you reference https://github.com/NixOS/nixpkgs/issues/483425 in the comment and remove "missing optional dependencies" from the comment?
