From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pdftotext: fix build
Date: Wed, 30 Sep 2026 20:02:44 +0000
Message-ID: <567910.rc4148805833@nixpkgs.nixlore.dev>
In-Reply-To: <567910.patch.6bdd352fb828@nixpkgs.nixlore.dev>
References: <567910@nixpkgs.nixlore.dev> <567910.patch.6bdd352fb828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567910#discussion_r4148805833
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2793,31 +2793,31 @@ with haskellLib;
> [...]
> +          name = "pdftotext-support-range-1.0-in-the-cli.patch";
> +          url = "https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69755/mbox";
> +          decode = decodeSourceHutMboxPatch;
> +          hash = "sha256-hZFMSI8Yyh5QIXMRs9VkBKPPP2IM+cbU2ILcqYc9oIw=";
> +        })
> +      ])
> +      # 2026-09-28: Stale bounds on bytestring, text, aeson, ansi-wl-pprint, optparse-applicative, range
> +      doJailbreak

Again, why not apply https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69756?
