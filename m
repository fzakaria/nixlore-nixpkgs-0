From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: mark broken because it will be removed
Date: Tue, 27 Oct 2026 17:44:06 +0000
Message-ID: <545066.c6449337895@nixpkgs.nixlore.dev>
In-Reply-To: <545066@nixpkgs.nixlore.dev>
References: <545066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545066#issuecomment-6449337895
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe "half-"dropping the package is not actually useful for the stable branch.

I believe exactly that is useful. We don't want to fully drop it because we want to keep the reverse dependencies around for one release cycle.
But with the package being broken in 26.11, people will have an incentive to migrate reverse dependencies to gtk3 or later.
The alternative would be only adding `meta.problems` without removing the code for gtk2 so that users can manually opt into gtk2 during one release cycle.
