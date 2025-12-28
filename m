From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] Merge master into staging-nixos
Date: Sun, 28 Dec 2025 20:57:37 +0000
Message-ID: <474878.c3695042010@nixpkgs.nixlore.dev>
In-Reply-To: <474878@nixpkgs.nixlore.dev>
References: <474878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474878#issuecomment-3695042010
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just network or Cachix problems: that part runs nix-build with `--max-jobs 0`, which causes the (admittedly unintuitive) error. 

https://github.com/NixOS/nixpkgs/blob/1fb8c4a2213e6cd0ab70eeab66a3d072d3d4f851/.github/workflows/eval.yml#L127-L148
