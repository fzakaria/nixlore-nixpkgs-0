From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: fix trace+docker failure by reverting trace_cmd bash path
Date: Thu, 19 Feb 2026 05:36:08 +0000
Message-ID: <491967.r3823590316@nixpkgs.nixlore.dev>
In-Reply-To: <491967@nixpkgs.nixlore.dev>
References: <491967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491967#pullrequestreview-3823590316
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I run `nix build -L github:mulatta/nixpkgs/fix-nextflow#nixosTests.nextflow` and it went fine.

I personally prefer a `/usr/bin/env -S bash`-based version because a) it's mandated by POSIX and I have yet to see a system that does not have `/usr/bin/env` (including docker containers) and b) maintainability of our patch is easier.


EDIT: clarification about docker

Reviewed-by: rollf <rollf@users.noreply.github.com>
