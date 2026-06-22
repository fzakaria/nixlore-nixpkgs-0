From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 22 Jun 2026 19:00:13 +0000
Message-ID: <534339.c4771910614@nixpkgs.nixlore.dev>
In-Reply-To: <534339@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#issuecomment-4771910614
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth I'm confused; this patch is specifically about augmenting RUNPATH to use $ORIGIN which is auto-patchelf.
This just makes the binaries _slightly more_ relocatable and seems like a good direction to head.

auto-patchelf AFAIK runs on ever `stdenv.mkDerivation` and is how the libraries included by that are then set to be resolved.
If I'm wrong, please let me know and I'll also fix the next thing as well.
