From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: show deprecated --keep-vm-state warning to users
Date: Sun, 25 Oct 2026 01:24:15 +0000
Message-ID: <575330.c6391915400@nixpkgs.nixlore.dev>
In-Reply-To: <575330@nixpkgs.nixlore.dev>
References: <575330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575330#issuecomment-6391915400
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ack. `argparse` has option abbreviation support (so you can pass `--keep-vm-st`). But I guess we don't care much.

---

I'll use [FutureWarning](https://docs.python.org/3/builtins/exceptions.html#FutureWarning) which seems to be the correct category for user visible deprecations.
