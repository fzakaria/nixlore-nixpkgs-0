From: "thislooksfun" <thislooksfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build aarch64-linux flake
Date: Wed, 07 Jan 2026 06:43:07 +0000
Message-ID: <471282.c3717545369@nixpkgs.nixlore.dev>
In-Reply-To: <471282@nixpkgs.nixlore.dev>
References: <471282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471282#issuecomment-3717545369
X-GitHub-Login: thislooksfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what changed, but it's working now! If anyone else is facing a similar situation, here are the steps I did (not sure which one actually solved it though):
1. Update the flake.lock file (I am now on 23735a82a828372c4ef92c660864e82fbe2f5fbe)
2. Clean up any old package (`nix-collect-garbage`)
3. Verify the nix store (`nix-store --verify --check-contents`)
4. Build the flake again
