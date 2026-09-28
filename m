From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: fix module for rundeck 6.x
Date: Mon, 28 Sep 2026 17:32:47 +0000
Message-ID: <563823.r5342419526@nixpkgs.nixlore.dev>
In-Reply-To: <563823@nixpkgs.nixlore.dev>
References: <563823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563823#pullrequestreview-5342419526
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Discussed with @liberodark (author) during NixCon's hacking time. 
- Adapt to new v6 while keeping support of v5 (in case of rollback).
- Fix looping in the test startup by setting `aclPolicies`'s `default`

Reviewed-by: ju1m <ju1m@users.noreply.github.com>
