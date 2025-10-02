From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lsp-bridge: 0-unstable-2025-06-28 -> 0-unstable-2025-09-30
Date: Thu, 02 Oct 2025 21:55:00 +0000
Message-ID: <447614.rc2400179843@nixpkgs.nixlore.dev>
In-Reply-To: <447614.rc2393487949@nixpkgs.nixlore.dev>
References: <447614@nixpkgs.nixlore.dev> <447614.rc2393487949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447614#discussion_r2400179843
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -47,6 +48,13 @@ melpaBuild {
> [...]
>      })
> +
> +    # Revert using quelpa repo to get check inputs
> +    (fetchpatch2 {
> +      url = "https://github.com/manateelazycat/lsp-bridge/commit/a999c8432817a806ed9ad74b5e918ab9612bd09b.patch";
> +      revert = true;
> +      hash = "sha256-NK6hooWn78Hk26tcQbIwUiiJuQ/hhlbLK+pgiZT//fI=";
> +    })

Strangely they both resolve to the same hash?
