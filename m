From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add support for more auth options
Date: Mon, 26 Jan 2026 14:59:07 +0000
Message-ID: <475735.c3800029359@nixpkgs.nixlore.dev>
In-Reply-To: <475735@nixpkgs.nixlore.dev>
References: <475735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475735#issuecomment-3800029359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how well you know Redis Sentinel, but unlike a regular Redis instance, a Sentinel rewrites the configuration file that it 'owns' in `/var/lib/redis-instancename/redis.conf` to store the Sentinel's ID, failover metadata, etc.

not at all 😅 

I think the change is fine, but maybe there is an easy gain how we can increase readability and code duplication without to much work or refactoring.
