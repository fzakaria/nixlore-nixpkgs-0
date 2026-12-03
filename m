From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vscode: 1.146.0 -> 1.149.0
Date: Thu, 03 Dec 2026 15:57:44 +0000
Message-ID: <597092.c7384023330@nixpkgs.nixlore.dev>
In-Reply-To: <597092@nixpkgs.nixlore.dev>
References: <597092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597092#issuecomment-7384023330
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In reply to [https://github.com/NixOS/nixpkgs/pull/597092#pullrequestreview-6173136338](https://github.com/NixOS/nixpkgs/pull/597092#pullrequestreview-6173136338):

I skipped the commits from PR [https://github.com/NixOS/nixpkgs/pull/589900](https://github.com/NixOS/nixpkgs/pull/589900) and [https://github.com/NixOS/nixpkgs/pull/593055](https://github.com/NixOS/nixpkgs/pull/593055) because:

master and 26.11(-beta) have dropped x86_64-darwin, so I would have had to fix that for every commit in between.
Resolving each conflict and adding x86_64-darwin back separately would be rather pointless and tedious work.
