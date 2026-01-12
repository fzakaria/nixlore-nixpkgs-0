From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: add filesystem type chooser with btrfs support
Date: Mon, 12 Jan 2026 23:54:02 +0000
Message-ID: <475297.r3653183392@nixpkgs.nixlore.dev>
In-Reply-To: <475297@nixpkgs.nixlore.dev>
References: <475297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475297#pullrequestreview-3653183392
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine to me given we already do some cursed stuff with hardware-configuration.nix here: https://github.com/NixOS/nixpkgs/blob/f403a0bae8c59aa6cd08693b840673aae5574a68/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py#L742-L784
Although in the future I would love to throw out all the logic from calamares and just have it be a thin wrapper for a beefier `nixos-generate-config`

Reviewed-by: vlinkz <vlinkz@users.noreply.github.com>
