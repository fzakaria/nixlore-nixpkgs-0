From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: simplify as a wrapper over mamba-cpp
Date: Sat, 15 Nov 2025 02:28:45 +0000
Message-ID: <460788.c3535428274@nixpkgs.nixlore.dev>
In-Reply-To: <460788@nixpkgs.nixlore.dev>
References: <460788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460788#issuecomment-3535428274
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer adding `ln -s $out/bin/manba $out/bin/micromanba` to manba-cpp and adding `micromanba = manba-cpp` to `pkgs/top-level/aliases.nix`. There's no point to add another derivation for this.
