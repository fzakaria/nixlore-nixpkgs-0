From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] python3Packages.pyyaml: 6.0.3 -> 6.0.4
Date: Mon, 23 Nov 2026 20:41:21 +0000
Message-ID: <591971.r6029173215@nixpkgs.nixlore.dev>
In-Reply-To: <591971@nixpkgs.nixlore.dev>
References: <591971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591971#pullrequestreview-6029173215
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

read through the diff upstream, looks simple and solid. on {release,staging}-26.05 merge-base, build `python3Packages.pyyaml` on all three major platforms and a few revdeps on x86_64-linux. seems fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
