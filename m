From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovim-require-check-hook: make sure plugin scripts are sourced
Date: Tue, 02 Jun 2026 19:27:51 +0000
Message-ID: <527228.c4606298037@nixpkgs.nixlore.dev>
In-Reply-To: <527228@nixpkgs.nixlore.dev>
References: <527228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527228#issuecomment-4606298037
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cmp` missing for all of those? Looks like they need overrides matching the other `cmp-*` 

Looks like this allows us to test the `after/plugin` properly because https://github.com/hrsh7th/cmp-calc/blob/main/after/plugin/cmp_calc.lua shows the dependency coming from there.
