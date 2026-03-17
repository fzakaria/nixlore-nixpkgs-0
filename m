From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triton-llvm: build with BUILD_SHARED_LIBS to reduce output size
Date: Tue, 17 Mar 2026 19:33:05 +0000
Message-ID: <500596.c4077517426@nixpkgs.nixlore.dev>
In-Reply-To: <500596@nixpkgs.nixlore.dev>
References: <500596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500596#issuecomment-4077517426
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smoke tested via torch & vllm on pkgsRocm & pkgsCuda on an Instinct MI210 and RTX 4090 respectively.  
Didn't run into any of the multiple LLVM versions fighting issues I worried about!
