From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ty: 0.0.99 -> 0.0.100
Date: Tue, 17 Nov 2026 23:34:20 +0000
Message-ID: <585735.c6964177773@nixpkgs.nixlore.dev>
In-Reply-To: <585735@nixpkgs.nixlore.dev>
References: <585735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585735#issuecomment-6964177773
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we have switched to `staging` branch instead of `staging-nixos` for mass-rebuild-causing changes now. https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds

if it has "10.rebuild-nixos-tests" and does NOT have "10.rebuild-linux: 501+" or "10.rebuild-darwin: 501+", you can send these to `staging-nixos` (no issue now, just for the future).
