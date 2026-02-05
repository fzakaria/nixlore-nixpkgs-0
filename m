From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.12.0 -> 1.13.0
Date: Thu, 05 Feb 2026 19:01:58 +0000
Message-ID: <487076.c3855611602@nixpkgs.nixlore.dev>
In-Reply-To: <487076@nixpkgs.nixlore.dev>
References: <487076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487076#issuecomment-3855611602
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the feedback @abathur. It did seem odd that the hash didn't get updated.
> 
> I used nix-update and nix-review to do the update, so I expected the had to be updated. 

I haven't used `nix-update`, but this recent issue sounds like what you're seeing:
- https://github.com/Mic92/nix-update/issues/537

> That said, where is the documentation on how to correctly author and locally test an update to a nix package?

I'm not sure if there's a terse, official guide focused on version bumps. I know there's broad information in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md and some more situational detail in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md, but the update-related sections in the latter focus on how automated updates work, and on how to _review_ package updates.

> Lastly, has a bug been filed on bats-core to fix the test issue? The linked PR was created on 11/05/2025, but I don't see any issues on bats-core around that time that seem to be related, but I might have missed them.

There's no dedicated issue. The first link in the second bullet in my comment leads to the question I posted about what we were seeing in the tests (to figure out if it was our fault, or something I should open an issue for) and they opened the PR in response.
