From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 31 Oct 2025 00:08:09 +0000
Message-ID: <437723.c3470761516@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3470761516
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m worried about the number of non‐trivial breaking changes that seem to have been caused by this PR merged ten days after the freeze, that have led to proposals for further breaking changes like https://github.com/NixOS/nixpkgs/pull/457120 or last‐minute implementations of complex features in core Nixpkgs components like https://github.com/NixOS/nixpkgs/pull/456908. I think we should reconsider shipping a change this drastic at this stage in the release unless the regressions can be fixed in a more simple manner. cc @leona-ya @jopejoe1

Edit: Actually #457120 isn’t a breaking change in itself, just a way to work around the `config` breaking change introduced here (at the expense of compatibility across stable and unstable), so I shouldn’t double‐count it.
