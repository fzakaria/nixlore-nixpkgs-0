From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.14.1 -> 0.16.1
Date: Fri, 21 Nov 2025 20:55:10 +0000
Message-ID: <461325.c3564563839@nixpkgs.nixlore.dev>
In-Reply-To: <461325@nixpkgs.nixlore.dev>
References: <461325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461325#issuecomment-3564563839
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things:
- An update of the package was tried, but since this PR exists, it was rejected: https://nixpkgs-update-logs.nix-community.org/beszel/2025-11-19.log
  The next update is scheduled on the 26th of November (I guess?), so maybe it will happen then again. @hatch01 you can decide if you want to keep the PR or let an auto update be triggered, which I can merge.
- The addition of `__darwinAllowLocalNetworking = true;` is small and usually could be included (albeit in a separate commit for that matter). It can maybe be include in one of the other two PRs, if you decide to close this one in favor of the first point.
