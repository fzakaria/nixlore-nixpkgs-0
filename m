From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/command-not-found: doesn't work for nushell
Date: Tue, 06 Oct 2026 20:42:27 +0000
Message-ID: <532042.c6025074844@nixpkgs.nixlore.dev>
In-Reply-To: <532042@nixpkgs.nixlore.dev>
References: <532042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532042#issuecomment-6025074844
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `programs.nix-index.enable = true` I have to add `$env.config.hooks.command_not_found = source ${pkgs.nix-index}/etc/profile.d/command-not-found.nu` to my nushell config. Does something similar exist for `programs.command-not-found.enable = true` now that the issue has been closed?
