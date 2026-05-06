From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: fix dummyConfig localMacAddress default
Date: Wed, 06 May 2026 22:00:31 +0000
Message-ID: <516513.c4392512581@nixpkgs.nixlore.dev>
In-Reply-To: <516513@nixpkgs.nixlore.dev>
References: <516513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516513#issuecomment-4392512581
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been told we might need to reopen the PR which really sucks, can you try rebasing first before we do that?

Sure! Rebased on latest `upstream/master`. At some point I was able to run ofborg checks, let me give this a try:

@ofborg test containers-ipv6-slaac
