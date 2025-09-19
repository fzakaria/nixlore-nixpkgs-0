From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: set CC env variable in wrapper
Date: Fri, 19 Sep 2025 19:05:37 +0000
Message-ID: <442368.c3313458998@nixpkgs.nixlore.dev>
In-Reply-To: <442368@nixpkgs.nixlore.dev>
References: <442368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442368#issuecomment-3313458998
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’d only be relevant for cgo, right?

Correct

> And generally you need a Nix build environment for our compiler wrappers to work properly.

Hm, I swear I've seen other compilers wrap themselves with `CC` for similar reasons, but either I'm mistaken or it has since changed. I think it makes sense to withdraw this PR then. Thanks for the review!
