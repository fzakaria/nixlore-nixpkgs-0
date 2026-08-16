From: "mornepousse" <mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coin3d: link zlib instead of dlopening it at runtime
Date: Sun, 16 Aug 2026 09:55:50 +0000
Message-ID: <553049.c5306847505@nixpkgs.nixlore.dev>
In-Reply-To: <553049@nixpkgs.nixlore.dev>
References: <553049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553049#issuecomment-5306847505
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My computer didn't like freecad but here's the rest:
> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 553049 --skip-package freecad` Commit: `1379e7c66ac776fedda5b3d64f6a6f145b726c25`
> ### `x86_64-linux`
> ✅ 6 packages built:

I also compiled FreeCAD here, since your test was unable to include it: it compiles without any issues with this modification (x86_64-linux), and libCoin.so links to zlib as expected.
