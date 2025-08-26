From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adios2: force use of -fallow-argument-mismatch
Date: Tue, 26 Aug 2025 19:55:17 +0000
Message-ID: <436512.c3225543424@nixpkgs.nixlore.dev>
In-Reply-To: <436512@nixpkgs.nixlore.dev>
References: <436512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436512#issuecomment-3225543424
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, another fixup to pass the build would be adding
DCMAKE_Fortran_FLAGS="-Wno-complain-wrong-lang" in cmakeFlags.

Looks like cmake dont like those "-fmacro-prefix-map" flags in NIX_CFLAGS_COMPILE when doing gfortran related tests.
