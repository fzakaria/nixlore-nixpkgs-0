From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Mon, 06 Oct 2025 13:45:45 +0000
Message-ID: <449123.c3371748672@nixpkgs.nixlore.dev>
In-Reply-To: <449123@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#issuecomment-3371748672
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Although this proposal is a non-functional change, it has far-reaching consequences for the Nix style guide. I am pinging several people to raise awareness:

Let's ping @NixOS/nix-formatting too; although focused on _formatting_ nix code, some members may have an interest in style guides too.

Since you pinged statix, let's cc the nixf-diagnose maintainer too @inclyc

> Considering the far-reaching consequences of this proposal, should this be elevated to an RFC, or is a PR discussion fine?

Most things can be decided in issues and PRs. That's even more true now we have a @NixOS/nixpkgs-core team who can make controversial decisions when necessary.

RFCs are only useful when we need to have complex and in depth discussion over a long drawn out period of time. Also, they are only effective when someone is able to proactively steer the RFC towards a  conclusion.

---

Personally, I'd like to avoid introducing trivial style rules that need to be enforced manually by authors and reviews.\* They usually result in nit-picky reviews that frustrate both the reviewer themselves and the PR author. Unless there's a good reason to add specific guidance, I strongly prefer having linters and formatters define and enforce the style guide where possible.

\*Of course, with enough effort this _could_ be enforced by a linter. I'm not opposed to discussing what the ideal style should be, assuming there is one; that way someone can go off and implement linting rules for that ideal style.
