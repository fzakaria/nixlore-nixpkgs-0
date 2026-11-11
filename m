From: "ewoodbury" <ewoodbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 11:24:06 +0000
Message-ID: <583926.c6794513730@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#issuecomment-6794513730
X-GitHub-Login: ewoodbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`include/sycl/stl_wrappers` is now searched before libstdc++. The other `dev/include` path stays after it.

067fa4acd adds your `std::div` / `std::complex` example to the spir64 test and to the test that clears `NIX_CFLAGS_COMPILE`. Both compile.
