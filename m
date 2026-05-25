From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.attrsets: performance improvements
Date: Mon, 25 May 2026 15:47:52 +0000
Message-ID: <523872.r4357697273@nixpkgs.nixlore.dev>
In-Reply-To: <523872@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872#pullrequestreview-4357697273
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think once a function reaches enough complexity it performance gains need justify for inlining vs dry.

Can you run https://github.com/hsjobeki/nix-eval-diff on this pr, or report your own metrics?
