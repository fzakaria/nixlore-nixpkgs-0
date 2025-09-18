From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_graalvm-ce:_24.0.2_=E2=86=92_25.0.0?=
Date: Thu, 18 Sep 2025 19:52:20 +0000
Message-ID: <444049.c3309419533@nixpkgs.nixlore.dev>
In-Reply-To: <444049@nixpkgs.nixlore.dev>
References: <444049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444049#issuecomment-3309419533
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outstanding issues are:

* PR #444088 
* Issue #444069 

The fix from 444088 is the first commit in this PR, so we could just merge this PR to get that fix.

We can either wait for a fix to #444069 (which is an easy fix, I think) or we could try modifying the `graalvm-ce` packaging so we could have multiple versions (e.g. 24.0.2 and 25) simultaneously and leave 24.0.2 as the default initially.
