From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.92.0 -> 0.111.0
Date: Fri, 06 Mar 2026 05:48:24 +0000
Message-ID: <497081.c4009743621@nixpkgs.nixlore.dev>
In-Reply-To: <497081@nixpkgs.nixlore.dev>
References: <497081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497081#issuecomment-4009743621
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a fix for the workspace issue in the staging branch, but it has not reached master yet.

However, with some clever workarounds, you can still get it working without the fix and without using importCargoLock.
See:
https://github.com/NixOS/nixpkgs/pull/486323
