From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress-unfuck: use cizra fork
Date: Mon, 07 Sep 2026 21:41:13 +0000
Message-ID: <560901.c5575883439@nixpkgs.nixlore.dev>
In-Reply-To: <560901@nixpkgs.nixlore.dev>
References: <560901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560901#issuecomment-5575883439
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the only non-formatting change is the replacement of `Event e` by `Event e = {}` in `g_src/enabler_input.cpp`? https://github.com/cizra/dwarf_fortress_unfuck/commit/29fddba2ad92039b95d8873b9b05bbded7111fd0

In that case, why not simply add a patch instead of moving to your fork?
