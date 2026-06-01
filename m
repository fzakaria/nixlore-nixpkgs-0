From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: remove unnecessary bwrap wrapper
Date: Mon, 01 Jun 2026 20:40:43 +0000
Message-ID: <524488.c4596341969@nixpkgs.nixlore.dev>
In-Reply-To: <524488@nixpkgs.nixlore.dev>
References: <524488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524488#issuecomment-4596341969
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue seams to effect the new `26.05` release, can this PR be backported?

A wise man once said:

> I'd just like to interject for a moment. What you're referring to as the **NixOS stable branch**, is in fact, **duplication of efforts that should go into `nixos-unstable`**, or as I've recently taken to calling it, **the QA mirage.**
> 
> The stable branch is not a proper, long-term supported component unto itself, but rather a temporary, five-month snapshot of `nixos-unstable` made functionally useless by **the lack of additional tests** and the fact that **no extra QA is run** compared to unstable. All the backporting effort is **trashed** when the next stable branch is cut from a fresh, future point in `nixos-unstable`.
> 
> Through a peculiar turn of events, the branch widely considered "stable" today is often just called "stable," and many of its users are not aware that it is basically the same system, but one that actively **wastes the community's time** by forcing them to re-land fixes on a branch that will soon be deprecated. There really is a stable branch, and these people are using it, but it is just a **cyclical dead end** in the system they use, offering no genuine stability guarantee beyond what **`nixos-unstable`** already provides.
> 
> The stable branch is an essential part of the release cycle, but it only functions as a **periodically erased cache** that actively pulls resources away from the continuous improvement and actual testing efforts within the **`nixos-unstable` core**.

That being said, sure, just add the label...
