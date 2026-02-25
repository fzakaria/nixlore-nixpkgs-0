From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation missing on when to add a warning to aliases
Date: Wed, 25 Feb 2026 07:20:54 +0000
Message-ID: <493853.c3957328861@nixpkgs.nixlore.dev>
In-Reply-To: <493853@nixpkgs.nixlore.dev>
References: <493853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493853#issuecomment-3957328861
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't care a lot about whether aliases should be warnAliases or not, but getting conflicting reviews on PRs is shitty and creates a deadlock situation.

I'm sorry about the conflicting reviews situation, but I'd like to point out that there is a way out of the deadlock _right now_; split the PRs in two:

1. create alias
2. convert alias to warnAlias

The first one can be backported to stable immediately and then the deprecation cycle is just as fast as "direct warnAlias" on nixpkgs-unstable.
