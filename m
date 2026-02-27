From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: drop texinfo dependency
Date: Fri, 27 Feb 2026 06:57:09 +0000
Message-ID: <494612.c3971178027@nixpkgs.nixlore.dev>
In-Reply-To: <494612@nixpkgs.nixlore.dev>
References: <494612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494612#issuecomment-3971178027
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ### `x86_64-darwin` (sandbox = relaxed)
> ❌ 2 packages failed to build:
> 
> 
> Error logs: `x86_64-darwin`
> 
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 2 packages failed to build:

`chrony` is already broken on `darwin`. The same error occurs on `hydra`, see [x86-64_darwin](https://hydra.nixos.org/build/322277373) and [aarch64-darwin](https://hydra.nixos.org/build/322277363).
