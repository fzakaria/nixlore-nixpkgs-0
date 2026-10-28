From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 17:20:55 +0000
Message-ID: <565635.c6475797115@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6475797115
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would like to get Whisper's test case somewhere so I can poke at it.

we just picked random packages to cross build, e.g. the compiler itself being cross built with `pkgsCross.aarch64-multiplatform.go` (the broken case, as described in the thread above) and cross building packages using go (so a regular native compiler) with `pkgsCross.aarch64-multiplatform.{goverview,caddy}`. nothing much fancy. if we recall correctly, we were thinking about manufacturing test cases of our own but never got around to it.
