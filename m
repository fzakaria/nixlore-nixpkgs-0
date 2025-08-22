From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klee: 3.1 -> 3.1-unstable-2025-07-11, bump to LLVM 18
Date: Fri, 22 Aug 2025 21:57:00 +0000
Message-ID: <435927.c3215786308@nixpkgs.nixlore.dev>
In-Reply-To: <435927@nixpkgs.nixlore.dev>
References: <435927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435927#issuecomment-3215786308
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the test disabling and asserts can be conditional on LLVM version. That way users can still overlay an older LLVM version if they want to use it. If a hello world still worked, and it was able to solve for some bitcode, that still seems useful, though I'll have to try with some examples I've got to verify how useful.

In any case, these problems will go away with a future Klee update. If we need to break things for now and a backport will fix them, that sounds fairly reasonable. 13 is way too old.
