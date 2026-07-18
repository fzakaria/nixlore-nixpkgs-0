From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sat, 18 Jul 2026 21:17:52 +0000
Message-ID: <524417.c5012960035@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-5012960035
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry that took a while. 

> As of getopt, [...] but I believe the favored one is util-linux, just because almost everyone has util-linux somewhere anyways. No idea about darwin.

Reverted.

>  I think substituteInPlace would be cleaner than patch.

Did that, although there is some problem with escaping " or '  for the $out variable in the code which is why I currently use two separate calls to substituteInPlace. If you have any kind of guidance on that it would be much appreciated. 

Ugh, accidentally used a conventional commit, force push again. Anyway if we can fix that last issue with the multiple commits, I will squash those commits back into the four previous ones and focus on updating the other extensions.
