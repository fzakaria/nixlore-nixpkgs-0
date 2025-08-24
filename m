From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: fails when flake.nix is not at the root of a local git repo
Date: Sun, 24 Aug 2025 11:02:53 +0000
Message-ID: <436214.c3218020414@nixpkgs.nixlore.dev>
In-Reply-To: <436214@nixpkgs.nixlore.dev>
References: <436214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436214#issuecomment-3218020414
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that's nothing to do with nixos-option, that's how _nix_ works. `flake.nix` needs to be at the root.

You can use `nixos-option -F path:/where/ever` as a workaround.
