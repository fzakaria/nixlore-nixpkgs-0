From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: only expose unit tests in passthru
Date: Tue, 05 May 2026 16:56:37 +0000
Message-ID: <516804.c4381329139@nixpkgs.nixlore.dev>
In-Reply-To: <516804@nixpkgs.nixlore.dev>
References: <516804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516804#issuecomment-4381329139
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've adjusted the wording more and moved everything into `passthru.tests` I've also put `librusty_v8`'s `passthru.tests` as part of `deno`'s so it's a single command.
This can mean a bunch more extra work by default but I think it's stuff we want to run anyway.

If someone wanted to skip them they could with some manual adjustment.

I've also added a note for why I kept the `preCheck` and `checkFlags` etc in the main derivation definition rather than shoving it inside the `overrideAttrs`.

LMK what you think. Feel free to mark this ready for review too if you'd like.
