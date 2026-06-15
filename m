From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xtb: init at 6.7.1
Date: Mon, 15 Jun 2026 11:52:01 +0000
Message-ID: <530405.r4487789972@nixpkgs.nixlore.dev>
In-Reply-To: <530405@nixpkgs.nixlore.dev>
References: <530405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530405#pullrequestreview-4487789972
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice to see you took the time to add xTB to Nixpkgs. We've had xTB for quite some time now in NixOS-QChem https://github.com/Nix-QChem/NixOS-QChem/blob/master/pkgs/by-name/xtb/package.nix and if you wish, I would be fine to be added as second maintainer to the new Grimme packages.

I think it would be a good idea to enable tests for xTB as it is numerically a brittle one and just recently OpenBLAS was broken specifically for xTB (https://github.com/Nix-QChem/NixOS-QChem/blob/master/pkgs/by-name/xtb/package.nix#L95 and https://github.com/Nix-QChem/NixOS-QChem/pull/831).

Also, the pkg-config file of xTB has been broken in the last release version and requires a patch https://github.com/Nix-QChem/NixOS-QChem/blob/master/pkgs/by-name/xtb/pkg-config.patch . This is only relevant if one includes xTB as dependency itself, but I do in my code. :)
