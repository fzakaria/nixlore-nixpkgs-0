From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 14:34:44 +0000
Message-ID: <429553.c3136634935@nixpkgs.nixlore.dev>
In-Reply-To: <429553@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#issuecomment-3136634935
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! With the most recent push to https://github.com/LordGrimmauld/nixpkgs/commits/audit-testing-full/, the testsuite now passes. And fair enough, you couldn't have known about the additional testsuite work i was doing.

The test suite complains about `vm-test-run-auditd> machine # [   36.458156] auditd[541]: Error receiving audit netlink packet (No buffer space available)`, but i'll have to cross-reference that with the old behavior. And seeing as the testsuite passes, that might well be an expected fail.

I'll take a look at the overall nix changes, now that the CI and unofficial tests pass.
