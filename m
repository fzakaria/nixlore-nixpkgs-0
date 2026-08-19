From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Wed, 19 Aug 2026 01:50:03 +0000
Message-ID: <537781.c5336525664@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#issuecomment-5336525664
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 seems like recent changes to gcc ng have caused eval to fail here, since it now uses `default-gcc-version` to select the package set in `all-packages.nix` (https://github.com/NixOS/nixpkgs/blob/2a5f5131b7d1be71ec7c8adf9deb07dbe7b0166d/pkgs/top-level/all-packages.nix#L3221). how do you want to handle this here? do you want to init `gccNGPackages_16` on master while keeping `gccNGPackages_15` around, switch from 15 to 16 in this pr, or switch back away from matching `default-gcc-version`?
