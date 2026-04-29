From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Wed, 29 Apr 2026 09:16:24 +0000
Message-ID: <511900.c4342339303@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4342339303
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the latest hydra fail for aarch64-linux that's on a normal builder `goofy-hopcroft`, next eval with `big-parallel` it should be scheduled on the beefier `hopeful-rivest` 🤞 

If it still has issues we may need to boost the timeout.
And yeah here I've only got a raspberry pi 4 B (4GB) and a VM with 4 Neoverse-N1 cores (24GB) so not ideal for v8 builds

> my aarch64 T14s

Thanks for doing a full build, just out of interest would that be a Snapdragon X Elite X1E-78-100 (3.40 GHz) with 32GB or so of memory?

> Deno is failing on all architectures

For the aarch64-darwin ones I'm not 100% sure if there are `big-parallel` builders, or since it [failed in the tests](https://hydra.nixos.org/build/327773667/nixlog/1) there might be something we need to fix/skip.
