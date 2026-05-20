From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Wed, 20 May 2026 09:56:10 +0000
Message-ID: <522003.c4497050801@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4497050801
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 >     * `clang_complete`, `csapprox`, `vim-dirdiff`, `vim-protobuf`: Looks like [`BSD-3-Clause`](https://spdx.org/licenses/BSD-3-Clause.html)?

It seems that nixpkgs hasn't a version od bsd-3-clause. It does have a modified version. (i used this command to check `nix eval nixpkgs#lib.licenses --apply 'ls: builtins.attrValues ls' --json | jq -r '.[].shortName' | sort -u | fzf`)
