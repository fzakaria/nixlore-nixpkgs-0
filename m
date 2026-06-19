From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.generated: set for script-created package sets
Date: Fri, 19 Jun 2026 19:57:02 +0000
Message-ID: <528290.c4754351936@nixpkgs.nixlore.dev>
In-Reply-To: <528290@nixpkgs.nixlore.dev>
References: <528290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528290#issuecomment-4754351936
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, unfortunately I ended up going for something more specialised for my use case: [`meta.requiresMaintainers`](https://github.com/NixOS/nixpkgs/pull/531180/changes/fe671a2bf8d1f31e38cd2105fe34665090eb3171). Here's the [all the additions](https://github.com/NixOS/nixpkgs/pull/531180/changes/9f2f0596b435ef6b47127848b7fe2ea329dddc6c).
