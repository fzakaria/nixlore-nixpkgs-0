From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: remove usage of `with`
Date: Tue, 28 Jul 2026 21:00:44 +0000
Message-ID: <546793.r4801763368@nixpkgs.nixlore.dev>
In-Reply-To: <546793@nixpkgs.nixlore.dev>
References: <546793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546793#pullrequestreview-4801763368
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is so much churn on these configuration files that adding these functions to the inherit list and removing them when not used anymore (temporarily!) is something I'd *really* like to avoid.

`with haskellLib` seems like it's *exactly* what `with` is for, I don't see a conceptual problem with it here.

I think there needs to be a very good argument to go ahead with this. Please provide this argument.
