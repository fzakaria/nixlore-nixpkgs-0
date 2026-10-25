From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: 2.15 -> 2.16.1
Date: Sun, 25 Oct 2026 22:34:43 +0000
Message-ID: <578968.r5645698730@nixpkgs.nixlore.dev>
In-Reply-To: <578968@nixpkgs.nixlore.dev>
References: <578968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578968#pullrequestreview-5645698730
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It failed for me.

```
powertop> building '/nix/store/cp58vb8sf2llzhiq58sy875120pcczrf-powertop-2.16.1.drv'
powertop> Running phase: unpackPhase
powertop> unpacking source archive /nix/store/5b8fhlc134pblmyc53401bpr1iflp1h9-source
powertop> source root is source
powertop> Running phase: patchPhase
powertop> substituteStream() in derivation powertop-2.16.1: ERROR: pattern /usr/share/hwdata/pci.ids doesn't match anything in file 'src/lib.cpp'
```
