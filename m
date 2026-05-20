From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Wed, 20 May 2026 11:09:30 +0000
Message-ID: <522003.c4497735539@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4497735539
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that nixpkgs hasn't a version od bsd-3-clause. It does have a modified version. (i used this command to check `nix eval nixpkgs#lib.licenses --apply 'ls: builtins.attrValues ls' --json | jq -r '.[].shortName' | sort -u | fzf`)

`BSD-3-Clause` SPDX License ID corresponds to `lib.licenses.bsd3`:

https://github.com/NixOS/nixpkgs/blob/6a7a7fd161fe3f27a9a80b5bdca50ea032f44b2d/lib/licenses/licenses.nix#L251-L254
