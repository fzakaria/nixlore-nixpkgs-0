From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 21:56:20 +0000
Message-ID: <514876.r4267666064@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#pullrequestreview-4267666064
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since `cohomcalg` no longer points to the tagged commit the version string ought to be updated.

Other than that, it seems [`mpsolve`](https://github.com/NixOS/nixpkgs/blob/9be4194bbeaa7ac63e23cfd8adde40170ee6a96e/pkgs/by-name/mp/mpsolve/package.nix#L48) lists its platforms as `lib.platforms.linux` which is why Macaulay2 won't even try to build on Darwin.

Fixing that is probably out of scope of this PR, so I'm happy to approve.

Reviewed-by: alejo7797 <alejo7797@users.noreply.github.com>
