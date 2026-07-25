From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lean4: 4.30.0 -> 4.33.0
Date: Sat, 25 Jul 2026 18:27:10 +0000
Message-ID: <545312.rc3650756450@nixpkgs.nixlore.dev>
In-Reply-To: <545312.patch.890d0fe013fc@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev> <545312.patch.890d0fe013fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312#discussion_r3650756450
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/lean4/default.nix b/pkgs/development/lean-modules/lean4/default.nix

This package fails to build for me. Similar to `pkgs/by-name/le/lean4/package.nix`, you have to remove the mimalloc patching and add openssl as a dependency, which I did in https://github.com/NixOS/nixpkgs/compare/master...i-love-lean:nixpkgs:lean4-bump2 as an example.
