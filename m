From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.pkgsLLVM.llvmPackages.libunwind`
Date: Wed, 06 Aug 2025 12:13:10 +0000
Message-ID: <431439.c3159915233@nixpkgs.nixlore.dev>
In-Reply-To: <431439@nixpkgs.nixlore.dev>
References: <431439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431439#issuecomment-3159915233
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of libcxx also emits the `argument unused during compilation` messages for `-rtlib=compiler-rt` and `-pie`. Could the `compiler-rt` (probably `compiler-rt-no-libc`) dependency be removed from libcxx?
