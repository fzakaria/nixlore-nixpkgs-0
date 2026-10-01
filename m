From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 3.6.3 -> 4.1.0, build from source
Date: Thu, 01 Oct 2026 15:07:23 +0000
Message-ID: <565131.c5934243975@nixpkgs.nixlore.dev>
In-Reply-To: <565131@nixpkgs.nixlore.dev>
References: <565131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565131#issuecomment-5934243975
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aliheidary1381
> 
> There's something weird in the version report of the CLI though:
> 
> ```
> ereslibre in 🌐 hulk in .cache/nixpkgs-review/pr-565131 via ❄️  impure (review-shell)
> ❯ results/fermyon-spin-x86_64-linux/bin/spin --version
> spin 4.1.0 (VERGEN_IDEMPOTENT_OUTPUT VERGEN_IDEMPOTENT_OUTPUT)
> ```
> 

Fixed it!
```
$ ./result/bin/spin --version
spin 4.1.0 (c0b3726a 2026-08-25)
```
