From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: doesn't start after updating to `26.11.20261001`
Date: Sat, 24 Oct 2026 08:08:04 +0000
Message-ID: <575803.c6381804825@nixpkgs.nixlore.dev>
In-Reply-To: <575803@nixpkgs.nixlore.dev>
References: <575803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575803#issuecomment-6381804825
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add `follows` to your Niri input.

https://github.com/WaffleLapkin/nixos/blob/63135fbf1a8dad2c31fc14c1314ce0650a76471b/flake.nix#L17
