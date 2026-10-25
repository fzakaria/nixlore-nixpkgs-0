From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre: drop
Date: Sun, 25 Oct 2026 23:38:58 +0000
Message-ID: <578893.c6404992537@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893#issuecomment-6404992537
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either this commit somehow breaks our script or you used it wrongly.

I am not quite sure what's happening here either.

When I run the regenerate script, it changes the inputs of the lua package from `lua` to `lua5_4` which I tried to undo manually (See force push https://github.com/NixOS/nixpkgs/compare/1c1689e18e1e6fc583d1d1387b92a74225fc4353..1df0dfe89e43d9bbe9d886bf77dc581beb74d3d4)

I think this was caused by https://github.com/NixOS/nixpkgs/pull/569839

When I restore the previous `lua` alias in all-packages.nix, the change from lua -> lua5_4 disappears, but the broken list is the same. Feel free to force push in here to attempt to fix my mess.
