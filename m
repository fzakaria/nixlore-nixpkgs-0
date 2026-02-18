From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Wed, 18 Feb 2026 20:14:45 +0000
Message-ID: <478074.c3922958447@nixpkgs.nixlore.dev>
In-Reply-To: <478074@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#issuecomment-3922958447
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could pin pretix-banktool at fints 4.2.4 for now.

I tried to find examples of how this would look like and found them in `pkgs/by-name/re/remarshal_0_17/package.nix` and other packages that use `overridePythonAttrs`.

@mweinelt Is https://github.com/NixOS/nixpkgs/pull/478074/commits/d4f2ed01afb867799065756634dc3e37070fa970 what you had in mind?  (I was not yet able to test it myself, because of https://github.com/MoritzR/fints2ledger/issues/45.)
