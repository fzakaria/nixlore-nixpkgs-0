From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nix: move nix.nixPath into nix.settings.nix-path"
Date: Tue, 06 Oct 2026 07:42:37 +0000
Message-ID: <570514.c6011726481@nixpkgs.nixlore.dev>
In-Reply-To: <570514@nixpkgs.nixlore.dev>
References: <570514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570514#issuecomment-6011726481
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarise:

- When `nix-path` is set in the `nix.conf` file, the environment variable `NIX_PATH` does not work ( same exact issue as https://github.com/NixOS/nix/issues/9574 )
- Ultimately the Lix team decided that this issue would be a wontfix ( https://git.lix.systems/lix-project/lix/issues/89#issuecomment-15246 )
- https://github.com/NixOS/nixpkgs/pull/336545 made it so every `nix.conf` has a `nix-path` value, therefore breaking all usage of the `NIX_PATH` env variable on systems using Lix
