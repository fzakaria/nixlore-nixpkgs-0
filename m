From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Sat, 13 Sep 2025 16:04:07 +0000
Message-ID: <439314.c3288576701@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3288576701
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, this seems to bootstrap and compile things fine on macOS.

It’s probably a no-op on Darwin. PIE is the default since 10.7. It’s required on aarch64-darwin. I don’t think ld64 will even link ARM64 code that is non-PIE.
