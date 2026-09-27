From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: fix pcsc-spy interpreter
Date: Sun, 27 Sep 2026 15:08:52 +0000
Message-ID: <560165.r5330682495@nixpkgs.nixlore.dev>
In-Reply-To: <560165@nixpkgs.nixlore.dev>
References: <560165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560165#pullrequestreview-5330682495
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I cherry-picked this onto master to test and it appears to work. Also tested reverting the change to ensure the test fails.

No backport needed since this package does not have `strictDeps` on stable.

Thank you and welcome to nixpkgs!

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
