From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gfan: 0.6.2->0.7, license update
Date: Mon, 15 Jun 2026 14:36:49 +0000
Message-ID: <531438.c4709046362@nixpkgs.nixlore.dev>
In-Reply-To: <531438@nixpkgs.nixlore.dev>
References: <531438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531438#issuecomment-4709046362
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrt the Sage build on various architectures:

- On `x86_64-linux` the failure's not really an issue, just an intermittent timeout. 
- The linbox failure is fixed on aarch64-linux with the openblas upgrade (https://github.com/NixOS/nixpkgs/pull/513589), which is currently on staging. But linbox has been broken for a while on aarch64-inux, so I wouldn't worry about it. As you can see, linbox is [fixed on staging-next-26.05](https://hydra.nixos.org/eval/1826282?filter=linbox&compare=1826176&full=).
- On aarch64-darwin, giac 2.0.0-19 (updated as part of #524260) broke the aarch64-darwin build, but it seems like a hard failure to reproduce locally according to https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-4566278727 -- I think @Feyorsh is the person to ask if you want to know about Sage on Darwin.
