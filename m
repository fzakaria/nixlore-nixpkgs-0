From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Wed, 20 May 2026 09:52:15 +0000
Message-ID: <522003.c4497008080@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4497008080
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this bug also appear for you?

> Some nix eval nixpkgs#vimPlugins.PACKAGE.meta.license have incomplete returns
    nix eval nixpkgs#vimPlugins.orgmode.meta.license returns only { fullName = "MIT"; }
    It should return { deprecated = false; free = true; fullName = "MIT License"; licenseType = "simple"; redistributable = true; shortName = "mit"; spdxId = "MIT"; url = "https://spdx.org/licenses/MIT.html"; }
    Same issue with telescope-nvim: {"fullName":"MIT"}

If yes, I think iit should be a new issue
