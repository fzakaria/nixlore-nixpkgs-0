From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] rke2: update all packages
Date: Fri, 25 Sep 2026 13:26:46 +0000
Message-ID: <563729.r5318209329@nixpkgs.nixlore.dev>
In-Reply-To: <563729@nixpkgs.nixlore.dev>
References: <563729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563729#pullrequestreview-5318209329
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests seem to be succeeding so far, but one thing I noticed: why do we have `k3s_1_36` in stable but not `rke2_1_36`? I'm not even sure how `k3s_1_36` got there, #517968 doesn't have any linked backport PRs but somehow its commit [is included](https://github.com/NixOS/nixpkgs/commits/release-26.05/pkgs/applications/networking/cluster/k3s/1_36) in `release-26.05`...

edit: Apparently #517968 was merged before the [26.05 branch-off](https://github.com/NixOS/nixpkgs/issues/503391) happened on May 24th, and then #522596 was merged just after on the 30th. Should we backport it?
