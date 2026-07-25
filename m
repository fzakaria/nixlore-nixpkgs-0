From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neural-amp-modeler-lv2: refactor
Date: Sat, 25 Jul 2026 18:50:16 +0000
Message-ID: <545062.r4779953206@nixpkgs.nixlore.dev>
In-Reply-To: <545062@nixpkgs.nixlore.dev>
References: <545062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545062#pullrequestreview-4779953206
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

couple minor things:
- would have been worth mentioning in the commit message or pr body that the version tag format changed upstream. its unusual for the tag format to change between versions so at first glance it seemed like a potentially unrelated change.
- `lib.licenses.gpl3` is [deprecated](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206). since you're adding yourself as maintainer i thought i'd raise it as something you might as well fix while doing this. in this case it should be `gpl3Only` since there's no "or (at your option) any later version" clause in the license or source.

Reviewed-by: samiser <samiser@users.noreply.github.com>
