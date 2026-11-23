From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: use sys `aws-lc` and `rust-jemalloc-sys`
Date: Mon, 23 Nov 2026 21:44:37 +0000
Message-ID: <587371.c7114860278@nixpkgs.nixlore.dev>
In-Reply-To: <587371@nixpkgs.nixlore.dev>
References: <587371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587371#issuecomment-7114860278
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Greetings,
> Did y'all happen to test this change on `stalwart_0_16` i.e. `0.16.27`? I am [getting a compilation error](https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7114467868) that is _suspiciously_ similar to the changes you implemented here afaiu. Something something AWS-LC.
> Thanks!

Woops, I hadn't bumped my `nixos-unstable-small` input. This PR was the fix indeed. Builds fine now. Sorry for the noise.
