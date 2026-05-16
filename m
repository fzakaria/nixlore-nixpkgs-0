From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: make preInstall hook
Date: Sat, 16 May 2026 00:15:43 +0000
Message-ID: <513823.r4302147854@nixpkgs.nixlore.dev>
In-Reply-To: <513823@nixpkgs.nixlore.dev>
References: <513823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513823#pullrequestreview-4302147854
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With the rebase, this is now passing diffoscope for all the font with explicit `{pre,post}Install`.

Checked:
```
pkgs/by-name/cm/cm_unicode/package.nix
pkgs/by-name/en/encode-sans/package.nix
pkgs/by-name/li/libre-baskerville/package.nix
pkgs/by-name/xk/xkcd-font/package.nix
pkgs/by-name/al/aleo-fonts/package.nix
pkgs/by-name/sn/sniglet/package.nix
pkgs/by-name/br/bront_fonts/package.nix
pkgs/by-name/br/brill/package.nix
pkgs/by-name/st/stix-two/package.nix
pkgs/by-name/eb/eb-garamond/package.nix
pkgs/by-name/lo/lora/package.nix
pkgs/by-name/xi/xits-math/package.nix
pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
pkgs/by-name/ru/rubik/package.nix
pkgs/by-name/fi/fira-code/package.nix
pkgs/by-name/fi/fira-sans/package.nix
pkgs/by-name/fa/fantasque-sans-mono/package.nix
pkgs/by-name/go/go-font/package.nix
pkgs/by-name/ap/apl387/package.nix
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
