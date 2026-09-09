From: "mcminnra" <mcminnra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Wed, 09 Sep 2026 19:37:48 +0000
Message-ID: <547255.rc3972300265@nixpkgs.nixlore.dev>
In-Reply-To: <547255.patch.d3961a35fa90@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev> <547255.patch.d3961a35fa90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#discussion_r3972300265
X-GitHub-Login: mcminnra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jagex-launcher/package.nix b/pkgs/by-name/ja/jagex-launcher/package.nix

jagex-launcher does support darwin as well. Derivation would need to be extended to support `.dmg`

https://osrs.runescape.com/download

All the other rs launchers in nixpkgs are unofficial, so people are likely going to want `darwin` for `jagex-launcher` as well.

https://search.nixos.org/packages?channel=unstable&query=runescape
