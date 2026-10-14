From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Wed, 14 Oct 2026 21:42:05 +0000
Message-ID: <535319.c6179125965@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-6179125965
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally the commits are structured weirdly. They're not really doing what the (primary) commit message is saying, e.g.
> 
> ```
> nixos/crowdsec: add test
> - add tests for crowdsec
> - adjust crowdsec-firewall-bouncer to work with crowdsec
> - fix permission issue for plugins
> ```
> 
> Fixing the permission issue and fixing functionality is not part of adding a test, but rather belongs in the refactor commit. If you say that that's too much for you, I can also change that in your branch.

Fair enough. I though simply squasing and rephrasing the commit messages might be enough :sweat_smile: 
I'm unsure what kind of changes you expect (should I just move some of the commit messages to the refactor-commit or do you want some changes to be moved as well?). I think it's faster if you apply the changes how you'd like them before you'll tell me what to do (and I may missunderstand you :sweat_smile: ), so yeah, go for it :+1:
