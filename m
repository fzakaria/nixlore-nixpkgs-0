From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Sat, 02 Aug 2025 03:31:00 +0000
Message-ID: <429117.c3146176068@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3146176068
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, doesn't build for me, fails in flash attention 
```
12 errors detected in the compilation of "/nix/store/s568h5fb050akvjfrpp954hzdadafmsf-vllm-flash-attn-2.7.4.post1/hopper/instantiations/flash_fwd_hdimall_bf16_sm90.cu".
``` 

I'm on sm89 - 3090s so not particularly relevant but I guess I can't opt out
