From: "Mozart409" <Mozart409@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: fix inverted tun.device length assertion
Date: Tue, 22 Sep 2026 13:46:35 +0000
Message-ID: <565501.c5777673427@nixpkgs.nixlore.dev>
In-Reply-To: <565501@nixpkgs.nixlore.dev>
References: <565501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565501#issuecomment-5777673427
X-GitHub-Login: Mozart409
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved the tunless test to the existing tests and added comments to describe what these tests do and link back to this pr.

I ran `nix-build -A nixosTests.nebula.connectivity` and every test passed and before committing `nix run nixpkgs#nixfmt nixos/tests/nebula/connectivity.nix` to format
