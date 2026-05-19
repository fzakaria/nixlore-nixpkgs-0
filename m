From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fflas-ffpack, macaulay2: build with Accelerate on darwin
Date: Tue, 19 May 2026 17:32:46 +0000
Message-ID: <521859.c4490357120@nixpkgs.nixlore.dev>
In-Reply-To: <521859@nixpkgs.nixlore.dev>
References: <521859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521859#issuecomment-4490357120
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no experience with Apple stuff but I see a few instances in Nixpkgs where `Accelerate.framework` is avoided (or at least kept behind a `callPackage` flag) in favour of `pkgs.blas` i.e. OpenBLAS.
