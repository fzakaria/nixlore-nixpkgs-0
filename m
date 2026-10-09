From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Fri, 09 Oct 2026 11:26:46 +0000
Message-ID: <556579.c6079933234@nixpkgs.nixlore.dev>
In-Reply-To: <556579@nixpkgs.nixlore.dev>
References: <556579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556579#issuecomment-6079933234
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think it's a good idea to bring back `passAsFile` for `__structuredAttrs = true`?

It is possible to implement at `stdenv.mkDerivation`-level.
