From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: fix build with forced system libraries
Date: Mon, 09 Nov 2026 19:08:14 +0000
Message-ID: <585169.c6748887503@nixpkgs.nixlore.dev>
In-Reply-To: <585169@nixpkgs.nixlore.dev>
References: <585169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585169#issuecomment-6748887503
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this derivation breaks because of store paths being present at all, then there is something extremely wrong with it. Part of the point of Nix is not doing that.

That was just a guess; I don't know if that's really the case. It might be due to a corruption error in the nix store
