From: "michimussato" <michimussato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clip: 1.0-unstable-2022-07-27 -> 1.0-unstable-2026-03-25
Date: Sun, 15 Nov 2026 10:50:05 +0000
Message-ID: <588152.rc4578061449@nixpkgs.nixlore.dev>
In-Reply-To: <588152.rc4578027292@nixpkgs.nixlore.dev>
References: <588152@nixpkgs.nixlore.dev> <588152.rc4578027292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588152#discussion_r4578061449
X-GitHub-Login: michimussato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clip/default.nix b/pkgs/development/python-modules/clip/default.nix

The `hash` and `rev` did not change since the initital commit (https://github.com/NixOS/nixpkgs/commit/03e7eabb5868b72d9230172bb487cc2f04d62ead#diff-e9e0c15d5509a98a2a1692ef88e0c3da26d26750027659a86fd012ef0c57b08d). 

The only thing that changed since then was the version scheme in https://github.com/NixOS/nixpkgs/commit/9f24d55246ce5675645e200778b0b208a8889ea0#diff-e9e0c15d5509a98a2a1692ef88e0c3da26d26750027659a86fd012ef0c57b08d. 

The date change could be reverted then and the PR name also to the initial title `python3Packages.clip: fix build` then. The `fix` would then just be the missing `standard-pkg-resources` dependency.

Would that make more sense?
