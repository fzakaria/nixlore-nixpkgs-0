From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frama-c: 31.0 -> 32.1
Date: Wed, 20 May 2026 07:40:38 +0000
Message-ID: <512924.c4495820080@nixpkgs.nixlore.dev>
In-Reply-To: <512924@nixpkgs.nixlore.dev>
References: <512924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512924#issuecomment-4495820080
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the response from upstream:

> Hi, thanks for the report. You're right, we did not release LUncov for Frama-C 32.0 and it seems that we forgot to push the compatible branch to this public repository. I pushed the [stable branch stable/germanium](https://git.frama-c.com/pub/ltest/luncov/-/commits/stable/germanium) which should be accessible here. Sorry for the time you took to fix it yourself.
>
> We do not plan to release LUncov for Frama-C 32.0, but the 33.0 release of Frama-C is coming soon and we'll release LAnnotate and LUncov once it does.

I therefore updated LUncov to the latest commit on that branch.
