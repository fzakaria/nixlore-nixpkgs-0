From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: workaround llvm 21 bug on aarch64-darwin
Date: Wed, 05 Nov 2025 02:51:02 +0000
Message-ID: <458701.c3488964346@nixpkgs.nixlore.dev>
In-Reply-To: <458701@nixpkgs.nixlore.dev>
References: <458701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458701#issuecomment-3488964346
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This is *not* fixing the original issue. Posted for reference since there's a claim this should have fixed the crash. It doesn't for me.~~

We figured out we should set `CPPFLAGS` instead of `CFLAGS`. This fixes the crash while LLVM 21 is used.
