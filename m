From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.calc-currency: init at 0-unstable-2024-12-07
Date: Sun, 16 Aug 2026 16:46:30 +0000
Message-ID: <552840.rc3792259933@nixpkgs.nixlore.dev>
In-Reply-To: <552840.rc3791012194@nixpkgs.nixlore.dev>
References: <552840@nixpkgs.nixlore.dev> <552840.rc3791012194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552840#discussion_r3792259933
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    homepage = "https://github.com/jws85/calc-currency";
> +    description = "Add currency units to Emacs Calc";
> +    license = lib.licenses.gpl3Plus;

Done: https://github.com/jws85/calc-currency/issues/6
