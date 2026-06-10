From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.fireworks-ai: 0.19.20 -> 1.2.0.alpha.71
Date: Wed, 10 Jun 2026 16:37:21 +0000
Message-ID: <530131.c4672290425@nixpkgs.nixlore.dev>
In-Reply-To: <530131@nixpkgs.nixlore.dev>
References: <530131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530131#issuecomment-4672290425
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure Darwin failure, but it is okay on Linux.

That darwin python 3.13 failure is strange. Let me see if I can repro.

UPDATE: Now it's failing in 3.14 with `sandbox=relaxed`. The build logs show the tests pass (or are skipped) without failures, but the build stops in the `pytestRemoveBytecode` phase. About to look at the crash logs.
