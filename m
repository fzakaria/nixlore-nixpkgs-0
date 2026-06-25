From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Thu, 25 Jun 2026 19:43:56 +0000
Message-ID: <534051.c4803549554@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4803549554
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A compiler is clearly a build time dependency. Moreover, in a cross-compilation scenario the compiler for the build systems architecture becomes a runtime dependency of a binary for a different target architecture.

If I interpreted this correctly, your point favors the current patch? 😂
