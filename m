From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-test-driver: drop unneeded qemu dep
Date: Sun, 24 May 2026 06:51:57 +0000
Message-ID: <523313.c4527646767@nixpkgs.nixlore.dev>
In-Reply-To: <523313@nixpkgs.nixlore.dev>
References: <523313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523313#issuecomment-4527646767
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I fully agree that this change makes sense and would be the right thing to do, we do have some tests that seemingly assume that a qemu package is available in the runner's context.
> [...]
> I believe we'd need to check which VM-tests have that assumption. Not sure if I have a good idea on how to communicate this to downstream users.

Yeah totally agree.

Let me fix those tests in this PR.
