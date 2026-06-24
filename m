From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] openblas: disable checks on i686-linux
Date: Wed, 24 Jun 2026 07:05:08 +0000
Message-ID: <534770.c4786734801@nixpkgs.nixlore.dev>
In-Reply-To: <534770@nixpkgs.nixlore.dev>
References: <534770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534770#issuecomment-4786734801
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.
Usually I think this should be added to the master branch first and then Backported, but it seems the release-26.05 branch overtook the staging one.
The Openblas 0.3.33 landet in 26.05 before unstable.

https://github.com/NixOS/nixpkgs/pull/513589
The staging branch just got merged into staging-next. Not sure what the correct procedure is here. Create the PR into staging-next and backport it from there?

Edit: I just tried building the i686 package on the current staging-next branch and it is the same issue. The test 15: zblas3 runs very slowly on i686, similar to 26.05 currently.
