From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] etcd_3_5: 3.5.21 -> 3.5.22
Date: Sat, 02 Aug 2025 15:15:21 +0000
Message-ID: <430176.c3146560357@nixpkgs.nixlore.dev>
In-Reply-To: <430176@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176#issuecomment-3146560357
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same error, I guess we should just disable that specific test, we have VM tests anyway?

I made a mistake. I *think* it may work now if you re-test. Sorry about the extra work.

Also moved Go version pinning to top-level to comply with override interface.
