From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: age
Date: Sat, 06 Sep 2025 06:27:48 +0000
Message-ID: <440519.c3261298373@nixpkgs.nixlore.dev>
In-Reply-To: <440519@nixpkgs.nixlore.dev>
References: <440519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440519#issuecomment-3261298373
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ..'development/python-modules/matplotlib-sixel { };

interesting, since the path in the nixos-unstable and master branches is correct, and i see no commit mentioning changing it. like, i don't think that's ever been in python-packages.nix

i'd suggest double checking that your input/channel is correct and up to date.
