From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstPackages: sync with Typst Universe as of 2026-11-29
Date: Tue, 01 Dec 2026 00:57:06 +0000
Message-ID: <595040.c7296922864@nixpkgs.nixlore.dev>
In-Reply-To: <595040@nixpkgs.nixlore.dev>
References: <595040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595040#issuecomment-7296922864
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes (at least) the nixos-unstable channel to be blocked because zettyp-core and zettyp-lsp each depend on the other.

https://hydra.nixos.org/build/355839071/step/1/log/tail

Reverting, please check with `nix-build nixos/release-combined.nix -A nixpkgs.release-checks` when you try again.
