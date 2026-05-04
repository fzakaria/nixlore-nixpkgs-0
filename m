From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.14.31 -> 1.14.33
Date: Mon, 04 May 2026 11:38:15 +0000
Message-ID: <515954.c4370710455@nixpkgs.nixlore.dev>
In-Reply-To: <515954@nixpkgs.nixlore.dev>
References: <515954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515954#issuecomment-4370710455
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj 
```
❯ nix build github:NixOS/nixpkgs/master#opencode
error: hash mismatch in fixed-output derivation '/nix/store/0maf0wk5aq4dbzzif43p3mcyzm66gy5k-opencode-node_modules-1.14.33.drv':
         specified: sha256-dbpqhVcjWr+puZhV0x7pR38iMjjZdbrJydKJ/qJfDeY=
            got:    sha256-Zfgx97up2qPnDSGYFTIjdEioLHp4YCZSIgMGR5Zi6k8=
error: Cannot build '/nix/store/n6f4755lkpcpm3rncik4wb3zm4i1m8qw-opencode-1.14.33.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4k6py7j8ba4kh32bvyj8zcb8x14rr77b-opencode-1.14.33
error: Build failed due to failed dependency

```
