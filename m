From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Fri, 05 Sep 2025 11:38:55 +0000
Message-ID: <440273.r3189034799@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#pullrequestreview-3189034799
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

re shader-slang, I'll reference the discussion in https://github.com/NixOS/nixpkgs/pull/436961

TL;DR: the LLVM mode is in a weird (non-functional) state anyway, so we'll probably have to refactor or remove it. Upstream currently doesn't seem capable to keep up with recent LLVM versions, so removing `withLLVM` might even be preferred for now.

I'm fine with simply marking it broken here so we can defer that decision.

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
