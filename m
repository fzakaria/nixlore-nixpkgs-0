From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust_1_97: build against LLVM 22
Date: Fri, 07 Aug 2026 13:23:04 +0000
Message-ID: <544495.c5217609832@nixpkgs.nixlore.dev>
In-Reply-To: <544495@nixpkgs.nixlore.dev>
References: <544495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544495#issuecomment-5217609832
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It resolves a problem at the expense of closure bloat that isn't necessarily going to get cleaned up when the default is bumped to 22 and then onwards to 23.  Getting Rust to use the default LLVM version was an effort, and it would be a shame to undo the progress we've made on that. The right fix is to upgrade the default LLVM.
