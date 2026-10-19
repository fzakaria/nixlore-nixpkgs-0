From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Mon, 19 Oct 2026 13:50:28 +0000
Message-ID: <575988.c6268822163@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#issuecomment-6268822163
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice expressions :). Maybe we can create a single `quartus` function at `pkgs/by-name/qu/quartus/`, that will contain all of the passthru data of each variant, and then the `pkgs/by-name/qu/quartus-prime-{lite,pro,standard}/package.nix` will only call `quartus.override { variant = ...; }`. I don't like the fact we use `overrideAttrs` like that. Alternatively, add a `passthruOverride ? {}` argument to make it easier for these expressions to override the passthru.

I was thinking of something similar (having a base `quartus` with everything in one place), I'll try and get all this consolidated.
