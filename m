From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.21 -> 0.1.21 built from source
Date: Thu, 31 Jul 2025 14:51:43 +0000
Message-ID: <429706.c3140283889@nixpkgs.nixlore.dev>
In-Reply-To: <429706@nixpkgs.nixlore.dev>
References: <429706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429706#issuecomment-3140283889
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjheng what do you mean ?
The last release was December 2024 and the previous methodology used binary artifacts.... that's 9 months at this point.
I would have thought building from source to be much more preferred.

For me personally, I started using symbolic macros in Starlark and the current version in nixpkgs doesn't support it whereas latest commit does.

I'm using this in a personal overlay right now and it works great.
I upstreamed it to help and move nixpkgs to source provenance.

I wasted a lot of time trying to get it to build with Bazel but bazel_7+ on nixpkgs doesn't work with the `buildBazelPackage` function.

Anyways, approve if you want.
