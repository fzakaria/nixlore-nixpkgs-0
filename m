From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Mon, 22 Sep 2025 06:31:04 +0000
Message-ID: <444745.c3317168069@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#issuecomment-3317168069
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-update sets nix in the PATH, so this must be caused by an overlay.

I only use `nix.package = pkgs.lix`, no nixpkgs-wide overlay for that. Building `nix-update` off of master with no overlays specified and running it with `-u autobase` still fails.

If it's the daemon that's emitting the message and not the CLI, then that would do it though.
