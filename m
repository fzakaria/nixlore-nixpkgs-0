From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*: Make libraries for jcef plugin available
Date: Thu, 06 Aug 2026 19:02:56 +0000
Message-ID: <546636.c5208408876@nixpkgs.nixlore.dev>
In-Reply-To: <546636@nixpkgs.nixlore.dev>
References: <546636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546636#issuecomment-5208408876
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry to hijack this thread :) Anyway for me to test it on 26.05 ?
@deksan

`$ NIXPKGS_ALLOW_UNFREE=1 nix run "github:baracoder/nixpkgs/rider-fix-jcef#jetbrains.clion" --impure`

---

This is currently waiting for a committer to merge. If any committer already approved the merge bot would also work, so I'll try it just in case one of you actually is a committer:

@NixOS/nixpkgs-merge-bot merge

Edit: Right, that wouldn't have worked anyway, it's not in by-name.
