From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 15:08:38 +0000
Message-ID: <446056.c3334650552@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3334650552
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's `--option cores 1` for `nix build` or just `--cores 1` for `nix-build` - ~~or you could `.overrideAttrs { enableParallelBuilding = false; }`~~ (scratch that, doesn't seem to work?)
