From: "cameron-git" <cameron-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_2: init at 13.2.0
Date: Tue, 10 Mar 2026 17:12:43 +0000
Message-ID: <498523.c4033090049@nixpkgs.nixlore.dev>
In-Reply-To: <498523@nixpkgs.nixlore.dev>
References: <498523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498523#issuecomment-4033090049
X-GitHub-Login: cameron-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

In cuda 13.1 and now with wider support in cuda 13.2 tileiras was added which is required for the new cuda tile based programming model.
It seems that this package is not included in the 13.1 package set nor as far as I can tell in the 13.2 one.

I'm new to nix (so apologies if this is the wrong place for this) and am not fully sure how cuda is packaged differently from normal nixpkgs but let me know if I can help to add this functionality.

```
nix-repl> cudaPackages_13_1.cuda_tileiras
error: attribute 'cuda_tileiras' missing
       at «string»:1:1:
            1| cudaPackages_13_1.cuda_tileiras
             | ^

nix-repl> cudaPackages_13_1.cuda_nvcc
«derivation /nix/store/rgjn91xgyj89byry94c2952i6payn5g1-cuda13.1-cuda_nvcc-13.1.115.drv»

nix-repl>
```
