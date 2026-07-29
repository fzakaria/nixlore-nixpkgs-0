From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 29 Jul 2026 08:20:17 +0000
Message-ID: <537429.c5114983278@nixpkgs.nixlore.dev>
In-Reply-To: <537429@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#issuecomment-5114983278
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, there's no eval warning?

Hm we don't have eval warnings for any other system aliases so far... But I agree this one might be worth pointing out.
(also at least one other alias says it should warn by now but does not: https://github.com/sepointon/nixpkgs/blob/282a7d66b62715a22cd69caaee7bcac4a63e7aae/lib/systems/examples.nix#L394)
