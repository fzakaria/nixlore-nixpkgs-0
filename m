From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Sat, 05 Dec 2026 13:10:23 +0000
Message-ID: <589626.c7438523436@nixpkgs.nixlore.dev>
In-Reply-To: <589626@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#issuecomment-7438523436
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regards to packaging and optional dependencies, I asked on the nixos matrix channel, and got this response from grimmauld:

> If it searches PATH, then it'll pick up environment.systemPackages probably, in which case i'd say you can be more conservative and add a smaller set of deps. Also if it is discovery via PATH, you may want to consider the unwrapped/wrapper model, then changing the packages it has integrated won't cause recompiles of the package.

Searching PATH here refers to luciole searching PATH for optional deps like bat. So you can be more conservative, but I can imagine it also depends on what you consider to be a good default user experience.
