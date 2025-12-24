From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lean-nvim: remove `nvim-lspconfig` from dependencies
Date: Wed, 24 Dec 2025 02:44:17 +0000
Message-ID: <466612.c3688471545@nixpkgs.nixlore.dev>
In-Reply-To: <466612@nixpkgs.nixlore.dev>
References: <466612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466612#issuecomment-3688471545
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20464073053

`aarch64-darwin` took too long.

`ghidra-extensions.ghidraninja-ghidra-scripts` fails on linux, which already has a dependency failure on master.

`autospy` fails on `x86_64-linux` and `x86_64-darwin`, looks like we also have to update it.

Edit: sorry, wrong PR
