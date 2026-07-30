From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix build with llvm 22 for several packages
Date: Thu, 30 Jul 2026 16:40:50 +0000
Message-ID: <494634.c5133674936@nixpkgs.nixlore.dev>
In-Reply-To: <494634@nixpkgs.nixlore.dev>
References: <494634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494634#issuecomment-5133674936
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will break the `gbenchmark` build on `gcc-17`. Proposed the constrain to `clang` as https://github.com/NixOS/nixpkgs/pull/547452
