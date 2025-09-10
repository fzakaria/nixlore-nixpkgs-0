From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer: 0.2.14 -> 0.3.1
Date: Wed, 10 Sep 2025 20:31:53 +0000
Message-ID: <438056.c3276409862@nixpkgs.nixlore.dev>
In-Reply-To: <438056@nixpkgs.nixlore.dev>
References: <438056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438056#issuecomment-3276409862
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Hi, I've been packaging VLLM and ran into this as well. Try this patch on `vllm-flash-attn'`:
> 
> > 
> 
> > Thanks, submitted the fix as #441776
> 
> > 
> 
> > Trying to build it now
> 
> 
> 
> You might want to investigate https://github.com/Dao-AILab/flash-attention/pull/1719#discussion_r2157529108 before merging @prusnak.

Yes, upstream pr 1723 which fixes this is also included in my pr to nixpkgs.
