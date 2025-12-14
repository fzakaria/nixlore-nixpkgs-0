From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sun, 14 Dec 2025 12:21:24 +0000
Message-ID: <464475.c3650859817@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3650859817
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did I misinterpret:
> 
> ```diff
> - $curlOpts
> + ${curlOpts[*]}
> ```
> 
> ?
> 
> I assumed that meant that shell code should treat `curlOpts` as an array.

That means it "can be" an array. We only warn (not throw) against it if users specify it as a list.
