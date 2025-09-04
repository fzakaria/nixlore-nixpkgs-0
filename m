From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Thu, 04 Sep 2025 17:56:18 +0000
Message-ID: <437208.c3254874018@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3254874018
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It will look like "no rebuilds", so people will assume "ah, staging doesn't apply".

Hence the big red rebuild label with a description saying “send it to `staging-nixos`”, right? 🤔

> The point I made was: A PR that rebuilds 5k+ regular packages _and_ all NixOS tests, should _still_ go to regular staging and _not_ to `kernel-updates`. If the name is `staging-nixos`, you might be mislead to think "ah, cool, this branch is the right one for this case", which is untrue.

Right. Well, we will of course need to document it in `CONTRIBUTING.md` regardless. Presumably, however, we could omit the tests rebuild label when there is an existing red rebuild label to avoid this?
