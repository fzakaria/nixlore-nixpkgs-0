From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 20:32:52 +0000
Message-ID: <507676.c4209436788@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4209436788
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the feedback has been given, what I would propose is to make a decision. Who is in charge to do so?

From my POV, NixOS modules become a bit more noisy, and yes regressions could happen. But it's a worthwhile tradeoff. For how many years did we have that conversation of reducing NixOS memory usage? And now we have a solution.

What's great with this approach is that it doesn't prevent the inversion of control. Or any other initiatives of defining a core set of modules. It's just mechanical.
