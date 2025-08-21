From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: parallelize checkout of multiple commits on tmpfs
Date: Thu, 21 Aug 2025 11:18:55 +0000
Message-ID: <435526.c3210107400@nixpkgs.nixlore.dev>
In-Reply-To: <435526@nixpkgs.nixlore.dev>
References: <435526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435526#issuecomment-3210107400
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a good change (I'll review shortly). Just to have the answers on record, I'll ask these skeptical questions:

How much memory remains available when we have 3 worktrees checked out on a tmpfs volume? I assume this varies per runner, as they each have different memory capacities?

In the past, some jobs were running out of memory and using swap. Is this a non-issue now? Would these changes make that more likely to happen again?
