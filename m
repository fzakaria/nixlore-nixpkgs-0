From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Mon, 06 Jul 2026 20:08:57 +0000
Message-ID: <524417.c4897166009@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-4897166009
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, given that we are talking about single `getExe` commit, I am fine. As of `getopt`, this is mess, because there are multiple implementations floating around, but I believe the favored one is `util-linux`, just because almost everyone has `util-linux` somewhere anyways. No idea about darwin. I guess, pass both, dispatch on architecture? I think `substituteInPlace` would be cleaner than patch.

But in general, I like this version of your patchset. Four nicely-separated commits of reasonable size. Thank you.

PS. I have no concerns using non-released version of extension. We still can have nice things even if the upstream maintainer is busy/retired.
