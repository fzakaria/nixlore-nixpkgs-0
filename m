From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: enable strictDeps
Date: Wed, 26 Aug 2026 21:06:41 +0000
Message-ID: <551829.c5431118801@nixpkgs.nixlore.dev>
In-Reply-To: <551829@nixpkgs.nixlore.dev>
References: <551829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551829#issuecomment-5431118801
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tested pretty broadly on weird cross and didn't find any breakage!

Great!

For reference, [llvm has also been strictified and structuralized pretty trivially ](https://github.com/NixOS/nixpkgs/pull/553112) so it seems the compilers are all well-behaved (as expected / hoped for!).
