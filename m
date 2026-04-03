From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.ipynb-nvim: init at 0-unstable-2026-01-31
Date: Fri, 03 Apr 2026 08:35:17 +0000
Message-ID: <506121.c4182541924@nixpkgs.nixlore.dev>
In-Reply-To: <506121@nixpkgs.nixlore.dev>
References: <506121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506121#issuecomment-4182541924
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak wow, thanks for pointing this out, I would not figure out that myself.

For now I just removed the grammar, since I am not sure how to properly fix this. (the obvious fix is fill `file-types` with `.ipynb`, but its probably wrong, since `ipynb.nvim` renderes its own representation, which is not pure `.ipynb`)
