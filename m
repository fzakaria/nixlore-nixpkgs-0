From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Wed, 03 Sep 2025 11:28:12 +0000
Message-ID: <436779.c3248844387@nixpkgs.nixlore.dev>
In-Reply-To: <436779@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#issuecomment-3248844387
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Note that this is a fundamental feature of the toolbox, it cannot be deprecated without a proper replacement.
> 
> As you said, this is a toolbox feature, outside the scope of nixpkgs (also nixpkgs strictly disallow fetching arbitrary urls at eval time, so this appearing in nixpkgs without a guarding warning is already dangerous enough). Giving a 8mo+ lead time on a trivial 10 line change is sensible by my definition
> 
> I've already included a warning msg here: https://github.com/NixOS/nixpkgs/pull/436779/files#diff-7f4e50ebbb8612b520ddd36d394747201d0f2bf116295e0b117308e2e3bda45bR74 with suggested solution
> 
> tldr; call builtin fetch tarball in downstream repo, and pass the absolute path to meta-fetch

Before implementing the deprecation, please provide a proof of concept as a PR on the toolbox, so that we can be affirmative that the solution indeed works.
