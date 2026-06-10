From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghc (armv7l cross)
Date: Wed, 10 Jun 2026 08:33:32 +0000
Message-ID: <466116.c4668186199@nixpkgs.nixlore.dev>
In-Reply-To: <466116@nixpkgs.nixlore.dev>
References: <466116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466116#issuecomment-4668186199
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a thing, LLVM 22 has the fix but the most recent ghc atm (9.14.1) has no support for it. Should resolve itself in next GHC release and switching to LLVM22.
