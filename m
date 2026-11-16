From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages_6.chicken: 6.0.0 -> 6.1.0
Date: Mon, 16 Nov 2026 14:07:22 +0000
Message-ID: <587760.c6918704628@nixpkgs.nixlore.dev>
In-Reply-To: <587760@nixpkgs.nixlore.dev>
References: <587760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587760#issuecomment-6918704628
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Usually I base changes on a few hours old master, so that they're easier to test&review – but I keep the PR's target branch at staging.

We can do this for future egg changes.

> (I don't know what you mean by the chance of breaking.)

@vcunat I was thinking we'd be unable to run nixpkgs-review, but there must be a way to do it against master on such a PR.  Is it just `-c commit`?  I guess that's what you mean by:

>  nixpkgs-review is still a little harder in such a workflow

I'll figure this out next time we have a similar PR.
