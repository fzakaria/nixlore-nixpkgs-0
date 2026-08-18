From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskellPackages.*: drop some inactive maintainers
Date: Tue, 18 Aug 2026 08:49:50 +0000
Message-ID: <553837.c5325851125@nixpkgs.nixlore.dev>
In-Reply-To: <553837@nixpkgs.nixlore.dev>
References: <553837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837#issuecomment-5325851125
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think I am inactive. If there is something to fix, let me know!

Your fast reaction certainly proves that you can be reached! :)

Currently nothing to be fixed. `xmonad` / one of its tests was broken earlier in the PR, but is not currently I believe.

My data here is certainly blurry for packages like `xmonad`, which had multiple maintainers, so there could have been nothing to fix anymore once you get to that notification.

Will change that commit.

> In my opinion, the problem is having a single incredibly long master-thread/issue. I don't have time to read through it, I apologize. If there are more targeted issues, it is much easier for me to react on them. Do you think it is possible to have a more targeted workflow?

I do agree with that, absolutely. I tried such a workflow once, it didn't really stick.

However, what should normally happen: You get pinged the *first* time on the new haskell-updates PR and you will "only" see a big comment listing all the failures with your name attached. This is fairly easy to go through. *After* that you get all the notifications for that PR only, not before.

So until we figure out a better workflow from our side, here's something that could work for you:
- When you get a notification for the haskell-updates PR, read through to find your name and deal with the issue.
- *Unsubscribe from the PR again*

This way, you will only get notified again, when we explicitly ping you again for another failure :)
