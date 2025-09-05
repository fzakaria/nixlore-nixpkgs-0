From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Prevent accidentally removing attrs without alias
Date: Fri, 05 Sep 2025 18:27:38 +0000
Message-ID: <440457.c3259362775@nixpkgs.nixlore.dev>
In-Reply-To: <440457@nixpkgs.nixlore.dev>
References: <440457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440457#issuecomment-3259362775
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CI can just fail if attrdiff.removed is not empty.

Uh, ehm, yeah... that would prevent us from *ever* removing anything.

I think that would need to be way smarter. Currently, aliases are entirely disabled for Evaluation, so we can't even tell whether there are aliases or not.
