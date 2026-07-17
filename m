From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] buildbox: 1.4.11 -> 1.4.13
Date: Fri, 17 Jul 2026 22:27:24 +0000
Message-ID: <540807.c5008077909@nixpkgs.nixlore.dev>
In-Reply-To: <540807@nixpkgs.nixlore.dev>
References: <540807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540807#issuecomment-5008077909
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to find the intermediate commit on master and cherry-pick it first, then cherry-pick the one from #539635.
