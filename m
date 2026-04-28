From: "rekyuu" <rekyuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender 5.1.0: segfault on startup due to LLVM version mismatch (LLVM 19 via OSL + LLVM 21)
Date: Tue, 28 Apr 2026 22:15:19 +0000
Message-ID: <508671.c4339471375@nixpkgs.nixlore.dev>
In-Reply-To: <508671@nixpkgs.nixlore.dev>
References: <508671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508671#issuecomment-4339471375
X-GitHub-Login: rekyuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to compile and run with `rocmSupport = true`. EEVEE seems to work fine, but I'm unable to render in Cycles with CPU or GPU:

```
01:32.727  cycles           | ERROR Failed to create HIPRT context
01:32.727  cycles           | ERROR Refer to the Cycles GPU rendering documentation for possible solutions:
                            | https://docs.blender.org/manual/en/latest/render/cycles/gpu_rendering.html
                            | 
01:33.457  operator         | ERROR Failed to create HIPRT context
```

I am able to use Cycles normally on 5.0.1. 

I normally render in EEVEE so sorry if I'm missing something obvious and reporting false negatives.
