From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: de-vendor lcms2, zstd, sqlite, libz
Date: Tue, 28 Jul 2026 16:08:05 +0000
Message-ID: <545634.c5106662322@nixpkgs.nixlore.dev>
In-Reply-To: <545634@nixpkgs.nixlore.dev>
References: <545634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545634#issuecomment-5106662322
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When removing the `__vendored_zlib_ng` build feature, the binary is indeed slightly smaller. I also tried to add the `LIBZ_SYS_STATIC=0` environment variable (see https://github.com/rust-lang/libz-sys/pull/252), but this didn't further decrease the binary size.
I have no definite proof, but I think there is no statically linked zlib remaining.
