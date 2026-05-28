From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: parallelize build_bin via Makefile jobserver
Date: Thu, 28 May 2026 17:12:22 +0000
Message-ID: <503809.c4566496620@nixpkgs.nixlore.dev>
In-Reply-To: <503809@nixpkgs.nixlore.dev>
References: <503809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503809#issuecomment-4566496620
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sorry for the noise, can we merge this one? I've been using this patch for a last two months on a large and very active cargo workspace without any issues.

I'm not a big fan of the additional complexity, rendering a makefile just to run things in parallel. Is it possible to use [rush](https://github.com/shenwei356/rush) or similar tools for this? That should be way less noisy.
