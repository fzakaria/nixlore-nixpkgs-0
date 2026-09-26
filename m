From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-unwrapped: migrate from fastfetch.minimal
Date: Sat, 26 Sep 2026 00:23:23 +0000
Message-ID: <531869.c5841471202@nixpkgs.nixlore.dev>
In-Reply-To: <531869@nixpkgs.nixlore.dev>
References: <531869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531869#issuecomment-5841471202
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also makes the minimal version of fastfetch still build with support for runtime discovery of optional dependencies.

Is it possible to disable this? Fastfetch may be fast to compile, but its dependencies aren't. I'd rather not compile GTK and SDL for a headless system even if they don't make it into the runtime closure.

Edit: forget "fast to compile". Some of its "dependencies" refuse to even compile at all depending on the target.
