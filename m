From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: auto_connect fails due to missing $MULLVAD_RESOURCE_DIR
Date: Sun, 02 Aug 2026 20:55:05 +0000
Message-ID: <533367.c5160298266@nixpkgs.nixlore.dev>
In-Reply-To: <533367@nixpkgs.nixlore.dev>
References: <533367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533367#issuecomment-5160298266
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure you're using the latest master? Our fixes are not on unstable yet.

Yes. I switched the package to `master`. I cannot find `relays.json` either under `/nix/store/6z6arvvs2dyd3nc5jdhnsyvzwwjxjhyz-mullvad-2026.3/`, which seems to be the [latest build](https://hydra.nixos.org/build/340286888).
