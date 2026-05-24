From: "MacDefender" <MacDefender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: compiler-rt-libc on x86_64-darwin
Date: Sun, 24 May 2026 09:28:10 +0000
Message-ID: <480849.c4527967930@nixpkgs.nixlore.dev>
In-Reply-To: <480849@nixpkgs.nixlore.dev>
References: <480849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480849#issuecomment-4527967930
X-GitHub-Login: MacDefender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to update my nix-darwin today I also run into errors with compiler-rt-libc-18.1.8 on aarch64-darwin:
error: no matching function for call to '__countl_zero'
error: no matching function for call to '__countr_zero'
error: use of undeclared identifier '__builtin_ctzg'
