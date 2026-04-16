From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: enable treesitter tests
Date: Thu, 16 Apr 2026 18:33:55 +0000
Message-ID: <509368.c4262521609@nixpkgs.nixlore.dev>
In-Reply-To: <509368@nixpkgs.nixlore.dev>
References: <509368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509368#issuecomment-4262521609
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those dependencies get to `buildInputs` instead of `checkInputs` (or similar), so you probably download CMake as well
https://github.com/NixOS/nixpkgs/blob/fbc6a6cc99fdc462a2fbe2da5f6806047fb3073b/pkgs/by-name/ne/neovim-unwrapped/package.nix#L160
