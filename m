From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.7 -> 0.20.0
Date: Thu, 10 Sep 2026 20:29:32 +0000
Message-ID: <561555.c5625012910@nixpkgs.nixlore.dev>
In-Reply-To: <561555@nixpkgs.nixlore.dev>
References: <561555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561555#issuecomment-5625012910
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can disable some tests due to flake'y or sandboxing. Refer to https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/beszel/package.nix#L72-L96
Please verify why they are failing, as  `TestFirstUserCreation` doesn't sound like a test that should be failing.
