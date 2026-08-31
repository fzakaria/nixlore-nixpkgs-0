From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.platforms: preprocess instead of generating at eval time
Date: Mon, 31 Aug 2026 17:25:58 +0000
Message-ID: <550871.c5481979294@nixpkgs.nixlore.dev>
In-Reply-To: <550871@nixpkgs.nixlore.dev>
References: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871#issuecomment-5481979294
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only little "important" thing I'm missing is an explicit statement that it's done this way for perf reasons such that nobody thinks about tearing down chesterton's fence in the future.

Added a mention to the commit message and the comment in `generate.nix`

> The code looks good to me at a glance. I'm a bit unsure about dropping the test fixtures because I don't think it'd catch a broken generation logic anymore? Pretty sure the test would still pass if generate = _: [ ].

I can add them back, but it seems a little silly to also require updating the tests when we add a new system. Is there some kind of middle-ground?
