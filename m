From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: 0.69.3 -> 0.70.2
Date: Tue, 14 Oct 2025 17:10:36 +0000
Message-ID: <448035.c3402863287@nixpkgs.nixlore.dev>
In-Reply-To: <448035@nixpkgs.nixlore.dev>
References: <448035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448035#issuecomment-3402863287
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the problem is, that this package is currently lacking a maintainer?

unrelated, you can be a Nixpkgs maintainer without commit perms. non-committing maintainers can only merge updates by our bot, only for their own packages and only if the recipe is in `pkgs/by-name`

> What are the requirements to become a maintainer?

- to have an entry in `lib.maintainers`? none
- to adopt a package? also none

in both cases, if you submit yourself, you imply that you're ready to be responsible for your packages/modules. make sure to commit either of these separately and keep the correct order. see https://github.com/NixOS/nixpkgs/tree/master/maintainers for more

ah, and one unwritten rule: don't make a PR for a single `maintainers: add YERSEL` commit, it better accompany some other change (like adopting a package/module and/or initiating it)

and in relation to this PR: you can open a new PR or adopt the package here either way
