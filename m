From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.88.0 -> 1.89.0
Date: Fri, 08 Aug 2025 15:16:41 +0000
Message-ID: <431899.c3168277237@nixpkgs.nixlore.dev>
In-Reply-To: <431899@nixpkgs.nixlore.dev>
References: <431899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431899#issuecomment-3168277237
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm fails to build on aarch64-darwin for me so I can't even get to building rustc, but I think that's just because I'm on a beta version of macOS. Not sure if there's anything I can do about that.

```
********************
Failed Tests (1):
  LLVM-Unit :: TargetParser/./TargetParserTests/HostTest/getMacOSHostVersion


Testing Time: 3225.17s

Total Discovered Tests: 61827
  Skipped          :    32 (0.05%)
  Unsupported      :  2552 (4.13%)
  Passed           : 59063 (95.53%)
  Expectedly Failed:   179 (0.29%)
  Failed           :     1 (0.00%)
FAILED: [code=1] CMakeFiles/check-all /tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/build/CMakeFiles/check-all
cd /tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/build && /nix/store/fnkxpb3jq5rpaj4m7h5zmbcw6lqad61q-python3-3.13.5-env/bin/python3.13 /tmp/nix-build>
ninja: build stopped: subcommand failed.
```
