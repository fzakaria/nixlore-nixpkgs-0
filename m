From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperglot: init at 0.7.3
Date: Sun, 21 Sep 2025 02:23:22 +0000
Message-ID: <444808.c3315444159@nixpkgs.nixlore.dev>
In-Reply-To: <444808@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808#issuecomment-3315444159
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did is running `nix-shell --run 'nixpkgs-review pr 444808'` and then `hyperglot`.

I think the common practice here is to still have the package in `pkgs/by-name` and use `buildPythonApplication`, but add a line `hyperglot = toPythonModule (pkgs.hyperglot.override { python3Packages = self; });` in `python-packages.nix`.
