From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Sat, 26 Jul 2025 12:00:50 +0000
Message-ID: <428430.c3121695189@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3121695189
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would actually still work because `NIX_CFLAGS_COMPILE` is already in the original. I assume you mean that `(stdenv.mkDerivation { }).overrideAttrs { NIX_CFLAGS_LINK = "bar"; }` would break, which is indeed the case?
