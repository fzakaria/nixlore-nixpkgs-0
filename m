From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: compile with systemd support flag
Date: Mon, 29 Sep 2025 13:10:00 +0000
Message-ID: <440226.c3346849190@nixpkgs.nixlore.dev>
In-Reply-To: <440226@nixpkgs.nixlore.dev>
References: <440226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226#issuecomment-3346849190
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the commit is merged upstream already, I think using *fetchpatch2* would be more appropriate to avoid the unsustainable growth of the *nixpkgs* repo.
That is, if the patch included here is taken verbatim from upstream, if changes had to be made for it to apply then vendoring it is of course reasonable.

I may have a look at this soon-ish, given that my cluster setup takes pains to side-step some of the systemd logic (for reasons), that way I could confirm whether or not this impacts anything other than the NixOS modules.
(where "no impact" is good of course)
