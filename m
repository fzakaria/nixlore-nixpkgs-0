From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.llvm (staging-next)
Date: Sat, 26 Sep 2026 06:33:05 +0000
Message-ID: <565696.c5843930822@nixpkgs.nixlore.dev>
In-Reply-To: <565696@nixpkgs.nixlore.dev>
References: <565696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565696#issuecomment-5843930822
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the associated patch can't apply until rocm [10](https://github.com/ROCm/llvm-project/blob/therock-10.0/cmake/Modules/LLVMVersion.cmake) which updates to basing on llvm 23.0.0. Broken file appears to have changes around the 22.1.0-rc1 release in llvm proper. 

Rocm 7.2.4 still bases on [22.0.0](https://github.com/ROCm/llvm-project/blob/rocm-7.2.4/cmake/Modules/LLVMVersion.cmake)
