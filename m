From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeDerivation: build less temporary lists
Date: Mon, 04 May 2026 00:49:41 +0000
Message-ID: <516258.r4217064936@nixpkgs.nixlore.dev>
In-Reply-To: <516258@nixpkgs.nixlore.dev>
References: <516258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516258#pullrequestreview-4217064936
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I was prepared to give an LGTM, but the eval report shows most stats actually regressing. I expected primops to regress, but not _everything_. I'd like to see a demonstration of a real time speedup from this, ideally from the profiler.
