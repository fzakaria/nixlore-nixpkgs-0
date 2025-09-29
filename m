From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: remove esbuild use in tests, keep denort in a separate output
Date: Mon, 29 Sep 2025 09:59:58 +0000
Message-ID: <445232.c3346063467@nixpkgs.nixlore.dev>
In-Reply-To: <445232@nixpkgs.nixlore.dev>
References: <445232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445232#issuecomment-3346063467
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmm, yeah I was looking at dropping this because bundling was pretty officially on the way out, but now it's back in 2.4 we probably need to provide a matching esbuild.

https://deno.com/blog/v2.4
