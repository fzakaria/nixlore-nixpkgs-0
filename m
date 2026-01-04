From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: 0-unstable-2025-02-16 -> 0-unstable-2025-11-06
Date: Sun, 04 Jan 2026 04:57:20 +0000
Message-ID: <470901.rc2659335516@nixpkgs.nixlore.dev>
In-Reply-To: <470901.rc2658829215@nixpkgs.nixlore.dev>
References: <470901@nixpkgs.nixlore.dev> <470901.rc2658829215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470901#discussion_r2659335516
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
> @@ -6,25 +6,67 @@
> [...]
> +      mv extensions/* .
> +      substituteInPlace elpaca.el \
> +        --replace-fail "lwarn '(elpaca installer)" \
> +                       "ignore '(elpaca installer)" \
> +        --replace-fail "warn \"Package.el" \
> +                       "ignore \"Package.el" \
> +        --replace-fail "(expand-file-name \"elpaca/\" elpaca-repos-directory)" \
> +                       "\"${placeholder "out"}/share/emacs/site-lisp/elpa/elpaca-${siteVersion}.0\""

Thank you, will apply.
