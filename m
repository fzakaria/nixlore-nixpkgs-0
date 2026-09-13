From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] consul: 1.22.7 -> 2.0.4
Date: Sun, 13 Sep 2026 11:50:54 +0000
Message-ID: <562640.c5653081177@nixpkgs.nixlore.dev>
In-Reply-To: <562640@nixpkgs.nixlore.dev>
References: <562640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562640#issuecomment-5653081177
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am inclined to merge this to fix the security issues despite the 1.* -> 2.* "major" version upgrade, because as per https://github.com/NixOS/nixpkgs/pull/526955

> Upstream changelog mentiones no breaking changes, even for Consul 2.0.0. The major version change is mainly to adapt to the change of release cycle and naming due to IBM's Hashicorp acquisition.

The only "breaking" change is in 2.0.4 with the security fix itself.
