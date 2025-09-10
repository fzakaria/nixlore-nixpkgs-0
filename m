From: "Baitinq" <Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: add baseline release
Date: Wed, 10 Sep 2025 07:14:45 +0000
Message-ID: <441599.c3273633000@nixpkgs.nixlore.dev>
In-Reply-To: <441599@nixpkgs.nixlore.dev>
References: <441599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441599#issuecomment-3273633000
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested that this works? IIRC the baseline binaries actually require AVX and the upstream response was a shrug. Since we need Bun to bootstrap Bun, there’s not much we can do without an upstream binary that doesn’t require AVX.
> 
> 
> 
> It says right in the code comments:
> 
> 
> 
> ```nix
> 
>     # The baseline builds are no longer an option because they too now require avx support.
> 
> ```

Ive tested this with a cpu with no AVX2 support and the baseline build works while the default one doesn't. I have not tested this with a cpu that doesn't support AVX all together.
