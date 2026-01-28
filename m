From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 28 Jan 2026 16:16:32 +0000
Message-ID: <470035.c3812251543@nixpkgs.nixlore.dev>
In-Reply-To: <470035@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#issuecomment-3812251543
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main point of Intel LLVM is SYCL. We have `adaptivecpp` in nixpkgs already, but for Intel GPUs, Intel LLVM is significantly better (and many libraries only support one or the other compiler).

Afaik they do intend to upstream eventually™, but for now their fork is required to get proper SYCL

IIRC LLVM wasn't a fan of `unified-runtime` for some reason or other, but some parts like libsycl have been merged already: https://github.com/llvm/llvm-project/pull/144372
