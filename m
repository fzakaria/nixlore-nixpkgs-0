From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.difftastic: patch executable path
Date: Sat, 08 Aug 2026 11:16:24 +0000
Message-ID: <550447.rc3740563605@nixpkgs.nixlore.dev>
In-Reply-To: <550447.patch.5ba09adb3315@nixpkgs.nixlore.dev>
References: <550447@nixpkgs.nixlore.dev> <550447.patch.5ba09adb3315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550447#discussion_r3740563605
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -159,6 +159,13 @@ let
>  
>            company-rtags = ignoreCompilationError (fix-rtags super.company-rtags); # elisp error
>  
> +          difftastic = super.difftastic.overrideAttrs (attrs: {

Could you move this after the `# keep-sorted start block=yes newline_separated=yes` line?  New additions should go there so that they are sorted.
