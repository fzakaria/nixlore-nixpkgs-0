From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Sat, 30 Aug 2025 12:26:49 +0000
Message-ID: <433833.c3239232974@nixpkgs.nixlore.dev>
In-Reply-To: <433833@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#issuecomment-3239232974
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the "PR / Build / NixOS manual" locally and it completes.

```
nix-build ci --arg nixpkgs ./. -A manual-nixos -A manual-nixos-tests
