From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 3.0.1 -> 3.2.1
Date: Sun, 14 Jun 2026 21:07:20 +0000
Message-ID: <531121.c4703055272@nixpkgs.nixlore.dev>
In-Reply-To: <531121@nixpkgs.nixlore.dev>
References: <531121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531121#issuecomment-4703055272
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff and changelog look good. I also tested it, works for me.

This fixes a critical impact security issue ([unauthenticated remote code execution](https://github.com/plausible/analytics/security/advisories/GHSA-mhcv-h7gf-57cf)).

We need to backport this to stable.
