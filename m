From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: refactor variants into package set
Date: Tue, 26 May 2026 18:39:22 +0000
Message-ID: <522698.c4547471882@nixpkgs.nixlore.dev>
In-Reply-To: <522698@nixpkgs.nixlore.dev>
References: <522698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522698#issuecomment-4547471882
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't review this extensively, but it passes my e2e tests with an override/overrideAttrs build. (The test covers tests qemu+ovmf+secure-boot on `aarch64`/`x86_64-linux`, so that's a good sign.)
