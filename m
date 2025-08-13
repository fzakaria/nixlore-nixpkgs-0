From: "i-can-not-program" <i-can-not-program@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cannot use new nix CLI without flakes
Date: Wed, 13 Aug 2025 23:53:28 +0000
Message-ID: <433516.c3186218223@nixpkgs.nixlore.dev>
In-Reply-To: <433516@nixpkgs.nixlore.dev>
References: <433516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433516#issuecomment-3186218223
X-GitHub-Login: i-can-not-program
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--flake` and `--file` are mutually exclusive? `nix build --file default.nix ...` is telling the new cli to **not** use flakes, and `nixos-rebuild --flake` is telling nixos-rebuild **to use** a flake (instead of importing `<nixpkgs/nixos>` to evaluate your entrypoint module, the old way), and `--file` is just evaluating a nix file (which does the module system evaluation itself).

`nixos-rebuild --file` uses the old nix cli (`nix-build`)
The request is for a way to make `nixos-rebuild` use the new nix3 cli without flakes, using the `--file` argument with the nix3 cli.
