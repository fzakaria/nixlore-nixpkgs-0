From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI rebuild guard should use a blocking review
Date: Sat, 04 Apr 2026 17:50:54 +0000
Message-ID: <506642.c4187486855@nixpkgs.nixlore.dev>
In-Reply-To: <506642@nixpkgs.nixlore.dev>
References: <506642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506642#issuecomment-4187486855
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'll try inventing additional bot users - one for each workflow

SGTM.

It may be better to think of them as one _App_ per _"review topic"_ or _"reason to block"_, rather than strictly "per workflow". In practice, that'll usually be the same thing, since we typically have one "reason to block" per workflow anyway.

IMO, this way of thinking will lead to more intuitive bot names, like `rebuild-count-bot` or `cherry-pick-checker`, instead of `workflow-xyz-bot`.
