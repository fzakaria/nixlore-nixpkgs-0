From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] rustfmt: fix on x86_64-darwin
Date: Tue, 12 Aug 2025 21:56:48 +0000
Message-ID: <427702.c3181155982@nixpkgs.nixlore.dev>
In-Reply-To: <427702@nixpkgs.nixlore.dev>
References: <427702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427702#issuecomment-3181155982
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Are you saying it's not an issue on unstable, but you don't know why, or are you saying it's unknown what the situation on unstable is?
> 
> If the latter, we should probably check first and then backport as usual if both branches are affected.

Sorry, my previous comment was unclear. I was able to rebuild the package fine on `master`.
As I tried once again to build `rustfmt` from `release-25.05`, it compiled just fine.
I have no idea why it was not working a few days ago.

I will close this PR as the failure cannot be reproduced anymore.
