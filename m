From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems, windows: Add MinGW tuple
Date: Sat, 02 Aug 2025 17:56:06 +0000
Message-ID: <430184.c3146642968@nixpkgs.nixlore.dev>
In-Reply-To: <430184@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184#issuecomment-3146642968
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the forth component needs to distinguish between ABI-compatible options.

For example (sort of), back int he day there was Debian GNU/kfreebsd, using glibc. (Not our like our BSD support using matching BSD kernels and libcs.) The config they used is `i386-kfreebsd-gnu`, and I don't think that was ABI compatible with regular FreeBSD very much (even if they both use the Itanium C++ ABI).
