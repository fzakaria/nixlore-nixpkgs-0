From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible builds: build date leaks into compressed manpages
Date: Wed, 20 Aug 2025 13:28:15 +0000
Message-ID: <434930.c3206346581@nixpkgs.nixlore.dev>
In-Reply-To: <434930@nixpkgs.nixlore.dev>
References: <434930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434930#issuecomment-3206346581
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Noi0103 discovered that this also affects the man page of the `gnum4` that is pulled in for `gmpxx` (aka gmp-with-cxx) (the top-level `gnum4` package is not affected), re-introducing `-n` to the gzip call fixes the issue as expected.
