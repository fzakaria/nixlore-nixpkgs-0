From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nix-config: fix build by unsetting NIX_PATH
Date: Sat, 15 Nov 2025 02:01:15 +0000
Message-ID: <459909.c3535388665@nixpkgs.nixlore.dev>
In-Reply-To: <459909@nixpkgs.nixlore.dev>
References: <459909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459909#issuecomment-3535388665
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this test wants to check if both noextra and extra config values are applied when using `nix.settings`.
https://github.com/NixOS/nix/issues/9487
