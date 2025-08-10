From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] spirv-llvm-translator: update all versions, support LLVM 20 and 21
Date: Sun, 10 Aug 2025 19:42:24 +0000
Message-ID: <432015.c3172851297@nixpkgs.nixlore.dev>
In-Reply-To: <432015@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015#issuecomment-3172851297
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, currently this defaults to LLVM 17 for ROCm, but `rocmPackages.llvm` is based on LLVM 18. Should this be updated?

Probably.
rocmPackages will be built using 19 after #427944, but AMD's LLVM fork it follows has a lot of backports and there's been some churn relating to amdgcnspirv.
