From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Thu, 27 Aug 2026 15:49:18 +0000
Message-ID: <552662.c5441649585@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5441649585
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, `tests.testers.runCommand.bork` also fails for me on current master (tested on `x86_64-linux` only).

Edit: [hydra agrees](https://hydra.nixos.org/job/nixpkgs/unstable/tests.testers.runCommand.bork.x86_64-linux), also on the other platforms.
