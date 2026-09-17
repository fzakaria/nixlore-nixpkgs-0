From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: remove effective dead code from preConfigure
Date: Thu, 17 Sep 2026 21:41:42 +0000
Message-ID: <564323.c5721622947@nixpkgs.nixlore.dev>
In-Reply-To: <564323@nixpkgs.nixlore.dev>
References: <564323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564323#issuecomment-5721622947
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some CMake Flags are injected from the output of buildbot/configure.py, which could produce (wrong) -DCMAKE_INSTALL_PREFIX flags.

Removing these lines causes build failure.
