From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Wed, 04 Nov 2026 17:59:14 +0000
Message-ID: <573155.c6638052916@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6638052916
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will at least go over all of them once and report back / make patches when done. There's no hurry to get this merge after all IMHO. But your call :-)

I'll defer to other maintainers on this, but we could:

1. disable checks on !x86_64-linux
2. disable all the failing package checks
3. try to fix as many as possible
4. accept the failures

If you feel like you have time to investigate these individually that's great, but I don't feel strongly that it all has to be fixed in this PR.
