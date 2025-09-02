From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.138.1 -> 1.140.1
Date: Tue, 02 Sep 2025 21:55:29 +0000
Message-ID: <437776.c3246919505@nixpkgs.nixlore.dev>
In-Reply-To: <437776@nixpkgs.nixlore.dev>
References: <437776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437776#issuecomment-3246919505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does someone understand why running
```
rm -r node_modules/.pnpm/**/{*.target.mk,binding.Makefile,config.gypi,Makefile,Release/.deps}
```
fails with `rm: missing operand`?
