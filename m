From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] papra: 26.4.0 -> 26.6.1
Date: Wed, 29 Jul 2026 08:28:40 +0000
Message-ID: <546691.r4805754674@nixpkgs.nixlore.dev>
In-Reply-To: <546691@nixpkgs.nixlore.dev>
References: <546691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546691#pullrequestreview-4805754674
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you cherry pick the commits from master instead of recreating them? It's preferred according to https://github.com/NixOS/nixpkgs/blob/250c7cd48f6e66891d1890257b34a1cde5f24bc8/CONTRIBUTING.md#how-to-backport-pull-requests.
You can make small changes in the cherry picked commit like using a different nodejs version since only that evaluates.
I've seen and used Not-cherry-picked-because when the commit was significantly different, e.g. unstable had v2 of the package, stable only had v1 and I had to backport security fixes that were v1 specific.
