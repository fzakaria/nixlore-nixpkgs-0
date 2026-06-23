From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nezha-theme-admin: 2.0.4 -> 2.2.4
Date: Tue, 23 Jun 2026 20:53:45 +0000
Message-ID: <533627.c4783377905@nixpkgs.nixlore.dev>
In-Reply-To: <533627@nixpkgs.nixlore.dev>
References: <533627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533627#issuecomment-4783377905
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So we should just delete it and regenerate it, instead of using the brittle script to rewrite the upstream lockfile?
> 
> Yeah, that's an approach, but it would change the dependency graph. I've updated `update.sh`, so we'll delete it before regenerating.

How long are we expecting the lockfile issue to persist? Having to have a huge custom update script just to workaround the issue seems, wasteful..
