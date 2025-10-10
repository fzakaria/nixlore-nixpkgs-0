From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.5.3 -> 2.5.4
Date: Fri, 10 Oct 2025 15:46:16 +0000
Message-ID: <450559.c3390861291@nixpkgs.nixlore.dev>
In-Reply-To: <450559@nixpkgs.nixlore.dev>
References: <450559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450559#issuecomment-3390861291
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches need some adjustment:

```
┃        > applying patch /nix/store/35g5abc6l739m7hrzhj3pwq5c450g93k-0005-tests-fix-deno-path.patch
┃        > patching file tests/unit/process_test.ts
┃        > Reversed (or previously applied) patch detected!  Assume -R? [n]
┃        > Apply anyway? [n]
┃        > Skipping patch.
┃        > 2 out of 2 hunks ignored -- saving rejects to file tests/unit/process_test.ts.rej
┃        For full logs, run:
┃               nix log /nix/store/cr76444bkzqc4p2wm1wmpmb4xbri5pn6-deno-2.5.4.drv
```
