From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayfx-unwrapped: 0.5.3 -> 0.6, scenefx{,_0_4,_0_5}: drop 0.4, move to pkgs/by-name, make 0_5 an alias
Date: Wed, 12 Aug 2026 10:19:14 +0000
Message-ID: <549685.c5265404870@nixpkgs.nixlore.dev>
In-Reply-To: <549685@nixpkgs.nixlore.dev>
References: <549685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549685#issuecomment-5265404870
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like before splitting the versions it was like this: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/sc/scenefx/package.nix. since  2 different are not needed now, ig we can move `scenefx` to `pkgs/by-name/sc/scenefx/package.nix` and just keep version 0.5 and just call `scenefx` in both `swayfx` and `mango`, remove `scenefx` related thing in `pkgs/top-level/all-packages.nix` and remove `pkgs/development/libraries/scenefx/`
