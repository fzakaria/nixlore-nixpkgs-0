From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Tue, 24 Feb 2026 20:14:24 +0000
Message-ID: <487081.c3954478004@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3954478004
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I do not have the test logs, sorry.  I hit it three or four times in a row and then have failed to hit it another three or four times in a row... I did say it was intermittent.  One of the failures I looked at in enough detail to see that it was apparently the `cmp` at https://github.com/coreutils/coreutils/blob/7002e025deeef59228c509b26fbee4311df6be87/tests/cp/sparse-to-pipe.sh#L36 complaining that `copy` was empty, but beyond that I have no more details.  If I see it happen again I'll try to catch logs.
