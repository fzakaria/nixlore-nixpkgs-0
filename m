From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odamex: 0.9.5 -> 11.1.1; add eljamm to maintainers
Date: Sat, 08 Nov 2025 09:46:17 +0000
Message-ID: <459626.c3506319908@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626#issuecomment-3506319908
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> execvp(/nix/store/112cmdzqzw5shj7rrci269nw0dxqs3ra-odamex-11.1.1/bin/odamex.app/Contents/MacOS/odamex, -waddir, ~/wad:) failed with error 2!
> execvp(/nix/store/112cmdzqzw5shj7rrci269nw0dxqs3ra-odamex-11.1.1/bin/odamex.app/Contents/MacOS/odamex, -waddir, ~/wad:) failed with error 2!

this error have a strange path, because I have:
/nix/store/112cmdzqzw5shj7rrci269nw0dxqs3ra-odamex-11.1.1/bin/odalaunch
/nix/store/112cmdzqzw5shj7rrci269nw0dxqs3ra-odamex-11.1.1/Applications/odalaunch.app

my odamex directory is set as /nix/store/112cmdzqzw5shj7rrci269nw0dxqs3ra-odamex-11.1.1/bin

Regarding the interface issues, I found this:
https://github.com/odamex/odamex/issues/1399 that maybe can be patched with https://github.com/odamex/odamex/pull/1402
