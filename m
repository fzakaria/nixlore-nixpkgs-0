From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy for closing abandoned PRs
Date: Thu, 12 Feb 2026 10:40:07 +0000
Message-ID: <484075.c3890086939@nixpkgs.nixlore.dev>
In-Reply-To: <484075@nixpkgs.nixlore.dev>
References: <484075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484075#issuecomment-3890086939
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be in favor of some automated closing of stale PRs, maybe with multiple stages of staleness e.g. with 3 labels:
- `2.status: stale`
- `2.status: very stale - closing soon`
- `2.status: decomposing - closed due to being stale`
