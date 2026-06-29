From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk_6_0: Fix build on powerpc64
Date: Mon, 29 Jun 2026 10:27:38 +0000
Message-ID: <517759.c4831436378@nixpkgs.nixlore.dev>
In-Reply-To: <517759@nixpkgs.nixlore.dev>
References: <517759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517759#issuecomment-4831436378
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it seems like LLVM's baseline for powerpc64 just… has AltiVec, I guess…

https://github.com/llvm/llvm-project/blob/40977001fcb190a509897aee592819cdd7e83740/llvm/lib/Target/PowerPC/PPC.td#L791-L796
