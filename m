From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages: add gfx1151 to gpuTargets
Date: Sat, 06 Sep 2025 14:04:50 +0000
Message-ID: <440359.c3262234318@nixpkgs.nixlore.dev>
In-Reply-To: <440359@nixpkgs.nixlore.dev>
References: <440359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440359#issuecomment-3262234318
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding gfx1151 to the list of broken arches to skip in torch would resolve the failures.

https://github.com/NixOS/nixpkgs/blob/a3f5d83229c23047905ee63df774b46ae31bedfd/pkgs/development/python-modules/torch/source/default.nix#L187-L190
