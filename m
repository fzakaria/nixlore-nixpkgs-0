From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic-unwrapped: add aarch64-linux support
Date: Thu, 30 Apr 2026 14:29:14 +0000
Message-ID: <514739.c4353307820@nixpkgs.nixlore.dev>
In-Reply-To: <514739@nixpkgs.nixlore.dev>
References: <514739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514739#issuecomment-4353307820
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it intended for aarch64-linux users to use the unwrapped Heroic package instead of the wrapped one?

Yeah, `steam.buildRuntimeEnv` is `x86_64-linux` only, so the main Heroic wrapper is a no-go currently. Without the wrapper, Heroic works fine, though it requires manually installing runtime deps like Wine.
