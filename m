From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build with `pkgsLLVM`
Date: Thu, 20 Aug 2026 01:17:42 +0000
Message-ID: <552872.c5349989687@nixpkgs.nixlore.dev>
In-Reply-To: <552872@nixpkgs.nixlore.dev>
References: <552872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552872#issuecomment-5349989687
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you figure out that `llvm-config` is coming from `pkgs`?

I'm just purely guessing. 

My previous approach was also from trial and error until it builds successfully. Combined with the linker error above, I came to the conclusion that somehow the `pkgsLLVM` override has used the wrong `llvm-config`.
