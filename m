From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: remove esbuild use in tests, keep denort in a separate output
Date: Sun, 28 Sep 2025 07:43:31 +0000
Message-ID: <445232.c3342485108@nixpkgs.nixlore.dev>
In-Reply-To: <445232@nixpkgs.nixlore.dev>
References: <445232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445232#issuecomment-3342485108
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's just a placeholder file we probably need to skip this too.
I'm suprised this only fails on darwin, or maybe I need to re-run things.

---

An alternative would be to have a pinned copy of esbuild but we should also patch deno so it uses our provided copy rather than downloading its own copy.
Maybe if I check the source it looks for a copy on the path with the exact matching version first? But I doubt it.
