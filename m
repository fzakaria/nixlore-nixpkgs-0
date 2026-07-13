From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] maintainers: add kacper-uminski, pyml: 20231101 -> 20250807, infer: init at 1.3.0, codechecker: 6.24.0 -> 6.28.0
Date: Mon, 13 Jul 2026 18:47:07 +0000
Message-ID: <541533.c4961428312@nixpkgs.nixlore.dev>
In-Reply-To: <541533@nixpkgs.nixlore.dev>
References: <541533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541533#issuecomment-4961428312
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @felixsinger @pbsds It seems `ocamlPackages.easy_logging` is not in stable yet. Do we still want to backport this?

To my knowledge backporting new packages is fine. It would be great if you could do that. I could try doing it, but I'm simply not into ocaml and I don't know how to do things there.

At least the CodeChecker update should be backported as it fixes CVEs.
