From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Thu, 23 Jul 2026 03:39:06 +0000
Message-ID: <542722.c5054035824@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5054035824
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I made `GIT_TREE_DIRTY` overridable from the `make` invocation, and also added direct Nix support in this PR: https://github.com/GlasgowEmbedded/glasgow/pull/1205

This not only frees you from the need to add a wrapper file to inject all the FPGA tools, but also makes startup quite a bit faster by not calling `tool --version` for every tool on every invocation and also hashing their binaries and data files.
