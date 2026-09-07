From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libaom: 3.12.1 -> 3.15.0
Date: Mon, 07 Sep 2026 22:48:28 +0000
Message-ID: <521697.c5576358258@nixpkgs.nixlore.dev>
In-Reply-To: <521697@nixpkgs.nixlore.dev>
References: <521697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521697#issuecomment-5576358258
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you update this to 3.15.0? (if not, just let us know and we'll make a pr.) that comes with

> * Bug 437872594: CONFIG_SHARED=1 produces an .a(rchive) file for static linking

which, from my testing, automatically fixes libheif. it'd be really nice to get these security fixes in.
