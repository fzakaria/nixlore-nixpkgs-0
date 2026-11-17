From: "brandonchinn178" <brandonchinn178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hooky: build with justStaticExecutables
Date: Tue, 17 Nov 2026 17:21:28 +0000
Message-ID: <579270.c6955518633@nixpkgs.nixlore.dev>
In-Reply-To: <579270@nixpkgs.nixlore.dev>
References: <579270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579270#issuecomment-6955518633
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- Are you referring to [`hackage2nix`](https://github.com/NixOS/nixpkgs/blob/2f758ed25dca9341a268d158f3b6a1f9cd4860ab/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml)? I didn't know this was a thing. Is it equivalent? I would like people to be able to reference hooky with `pkgs.hooky`, without knowing it's a Haskell package like `pkgs.haskellPackages.hooky`. Is that supported in hackage2nix? Are static executables also supported by hackage2nix?
