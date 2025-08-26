From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: i3ipc (Python)
Date: Tue, 26 Aug 2025 11:58:18 +0000
Message-ID: <437058.c3223882107@nixpkgs.nixlore.dev>
In-Reply-To: <437058@nixpkgs.nixlore.dev>
References: <437058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437058#issuecomment-3223882107
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `final: prev:` has been the preferred overlay syntax for a while now tho … but for some reason the AIs parrot the `self: super:`. These `checkPhase` `echo`s aren’t super useful & can be dropped.

I already have the tests skipped in a couple packages in an overly… & it has _always_ been Python packages as the offender for tests breaking perpetually. I guess I will add another… so frustrating.
