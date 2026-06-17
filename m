From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Wed, 17 Jun 2026 16:51:50 +0000
Message-ID: <530494.c4733041814@nixpkgs.nixlore.dev>
In-Reply-To: <530494@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#issuecomment-4733041814
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to build `flintc` from source, but I'm running into some issues.  For one thing, [the docs](https://flint-lang.github.io/wiki/v0.3.5-core/developer_guide/flintc/setup.html) say that Cmake and git are needed in order to build LLVM.  In order to do things in the "Nix way", it would be better to use LLVM as it's already packaged elsewhere.  I don't see an option to disable building LLVM.
