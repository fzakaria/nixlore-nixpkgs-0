From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yq-go: add manpage
Date: Sat, 30 Aug 2025 20:19:16 +0000
Message-ID: <438269.c3239522017@nixpkgs.nixlore.dev>
In-Reply-To: <438269@nixpkgs.nixlore.dev>
References: <438269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438269#issuecomment-3239522017
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't consider the dependency on pandoc a big problem especially because yq-go has below 10 reverse deps.

Well, the dependencies on pandoc *are* a problem for the haskell-updates workflow, though: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3228261178

But yeah, fewer than 10 reverse deps doesn't make much of a difference in the bigger picture. But it *is* something to consider.
