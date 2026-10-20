From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Tue, 20 Oct 2026 19:48:08 +0000
Message-ID: <531687.rc4329547471@nixpkgs.nixlore.dev>
In-Reply-To: <531687.patch.57d405d5dab8@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev> <531687.patch.57d405d5dab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#discussion_r4329547471
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -709,7 +709,7 @@ let
>            mozc = super.mozc.overrideAttrs (attrs: {
>              postPatch = attrs.postPatch or "" + ''
>                substituteInPlace src/unix/emacs/mozc.el \
> -                --replace '"mozc_emacs_helper"' '"${pkgs.mozc}/bin/mozc_emacs_helper"'
> +                --replace '"mozc_emacs_helper"' '"${pkgs.emacs-mozc}/bin/mozc_emacs_helper"'

```suggestion
                --replace-fail '"mozc_emacs_helper"' '"${pkgs.emacs-mozc}/bin/mozc_emacs_helper"'
```
