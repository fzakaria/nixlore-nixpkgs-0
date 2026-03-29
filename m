From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim[-unwrapped]: 0.11.6 -> 0.12.0
Date: Sun, 29 Mar 2026 21:42:10 +0000
Message-ID: <504078.c4151146683@nixpkgs.nixlore.dev>
In-Reply-To: <504078@nixpkgs.nixlore.dev>
References: <504078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504078#issuecomment-4151146683
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review --system aarch64-linux -p vimPlugins` **regressions**:
- vimPlugins.conjure
- vimPlugins.neotest
- vimPlugins.sg-nvim

~~Will post darwin tomorrow, and seems like someone is already running `nixpkgs-review --systems all`, so I will leave it for them~~ Nix loves to dead lock on long nixpkgs-review runs
