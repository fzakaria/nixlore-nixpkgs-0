From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Mon, 15 Dec 2025 21:52:03 +0000
Message-ID: <471061.c3657759760@nixpkgs.nixlore.dev>
In-Reply-To: <471061@nixpkgs.nixlore.dev>
References: <471061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471061#issuecomment-3657759760
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, how about this?

Edit: Actually I'm not sure what I did now is allowed?

> Ensure the commits exist on the master branch. In the case of squashed or rebased merges, the commit hash will change and the new commits can be found in the merge message at the bottom of the master pull request.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes

I guess I would need to also chery-pick these commits properly, but I can't, there are too many conflicts:

- https://github.com/NixOS/nixpkgs/commit/3cffb9cc70a4c54851f3765d2890f453b47ac488
- https://github.com/NixOS/nixpkgs/commit/8a64ca6114ffb5c723344f2415268aa07cfd5b25
- https://github.com/NixOS/nixpkgs/commit/c0ec79be1d73c97dfdb980ad36a82951292e3ee6

I added the `Not-cherry-picked-because: <reason>` footer to the first commit now, I hope that's correct? Sorry I've never done this...
