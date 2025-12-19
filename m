From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Fri, 19 Dec 2025 18:10:35 +0000
Message-ID: <471546.c3676036636@nixpkgs.nixlore.dev>
In-Reply-To: <471546@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#issuecomment-3676036636
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for opening this, I also have tests failing (hanging forever) on x86-64 Linux/NixOS.
> 
> ```shell
> nix-build -I nixpkgs=. --arg config '{ allowUnfree = true; cudaSupport = true; openclSupport = true; rocmSupport = false;}' --option allow-import-from-derivation false -A python313Packages.torchao
> ```

Could you open an issue documenting what's broken? I'll be happy to write the matching PR.
