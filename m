From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.11.3 -> 2.11.4
Date: Wed, 03 Jun 2026 11:41:06 +0000
Message-ID: <527408.c4611930625@nixpkgs.nixlore.dev>
In-Reply-To: <527408@nixpkgs.nixlore.dev>
References: <527408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527408#issuecomment-4611930625
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2.11.4 was just tagged in dist
> 
> https://github.com/caddyserver/dist/releases/tag/v2.11.4

Done. It seems like the archive contents are the same. 

> also i prefer rebasing this bump on top of #524860

That does seem nicer, but I don't know that it makes sense to delay a security update (apparently fixing four issues, according to the changelogs) on review of another unmerged PR. If you feel particularly strongly I'd be happy to change it, but I'd rather just rebase this if that gets shipped first.
