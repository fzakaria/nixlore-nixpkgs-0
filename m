From: "Katzenbiber" <Katzenbiber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: launches bun instead of opencode
Date: Sun, 09 Nov 2025 19:57:33 +0000
Message-ID: <460123.c3508781352@nixpkgs.nixlore.dev>
In-Reply-To: <460123@nixpkgs.nixlore.dev>
References: <460123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460123#issuecomment-3508781352
X-GitHub-Login: Katzenbiber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to debug what actually goes wrong, I tried to downloading the `package.nix` and building with `nix-build -E 'with (import <nixpkgs> {}); pkgs.callPackage ./package.nix {}'`.

This actually works... No idea what is going wrong on a NixOS install with the cached package...
