From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vllm: 0.16.0 -> 0.18.1
Date: Wed, 01 Apr 2026 08:34:51 +0000
Message-ID: <504975.c4168451371@nixpkgs.nixlore.dev>
In-Reply-To: <504975@nixpkgs.nixlore.dev>
References: <504975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504975#issuecomment-4168451371
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the upstream tarball did update? At least i get the following hash mismatch, when i try your PR:

```
nix run github:NixOS/nixpkgs/pull/504975/head#vllm -- --help
error: hash mismatch in fixed-output derivation '/nix/store/3by18bl2xrari7nq4rdcj4hwswgh22zq-source.drv':
         specified: sha256-X9bvzKar0NCdAHOQuQvHCCyFwU5VIMhWpBsI6P2DDIc=
            got:    sha256-oFlvsBqyskI30ZeTQRs2UiDCqejDSbU8PnBEG0LF+vw=
error: Cannot build '/nix/store/qa7f9ncf9zg62di99kchy9kxy5ildrlb-python3.13-vllm-0.18.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vn812llanfpfkzzhrl31bbkk65hc3iii-python3.13-vllm-0.18.1-dist
         /nix/store/xcna52miawzyb7p6m6vn7fg6a8p37agp-python3.13-vllm-0.18.1
```
