From: "x13-me" <x13-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 9.0.8 -> 10.0.0
Date: Wed, 25 Mar 2026 18:09:55 +0000
Message-ID: <502580.c4128695050@nixpkgs.nixlore.dev>
In-Reply-To: <502580@nixpkgs.nixlore.dev>
References: <502580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502580#issuecomment-4128695050
X-GitHub-Login: x13-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds for me, but:
* the wrapper still sets `KICAD9` env vars, manually setting `KICAD10` vars does work
  * fix in `package.nix`
* warnings about missing design block libs, expected given that this is a new feature
  * fix in `update.sh` and `libraries.nix`
  
I'm not confident in my own code quality to fix this
