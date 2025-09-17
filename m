From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_4: remove
Date: Wed, 17 Sep 2025 15:23:19 +0000
Message-ID: <435349.c3303515443@nixpkgs.nixlore.dev>
In-Reply-To: <435349@nixpkgs.nixlore.dev>
References: <435349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435349#issuecomment-3303515443
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But IMO we can wait until the next release in november with this PR.

This upkeep is long overdue since etcd 3.5 is long available in nixpkgs stable. Etcd 3.4 users in stable can already bump etcd to 3.5. So having to wait for next release does not make sense, since the upgrade for etcd is already available at stable, that would lead to a situation of having 3 different etcd versions in stable which is not the upkeep target. I've been delaying this removal a lot. At some point someone has to either maintain downstream packages or we have to mark it broken. I'd prefer removing etcd 3.4 before release. Also PR will conflict again soon (it just happened).
