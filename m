From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {llvmPackages.{compiler-rt,libcxx,libunwind},windows.mingw_w64}: enable ARM64X
Date: Thu, 10 Dec 2026 16:55:10 +0000
Message-ID: <599956.c7593646787@nixpkgs.nixlore.dev>
In-Reply-To: <599956@nixpkgs.nixlore.dev>
References: <599956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599956#issuecomment-7593646787
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m changing this to target staging because it requires LLVM 23, which is the default in staging after https://github.com/NixOS/nixpkgs/pull/562683 was merged. I’ve made the LLVM configuration conditional, but it seems preferable not to do this with MinGW-W64.
