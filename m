From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_22: 22.1.0-rc3 -> 22.1.2
Date: Wed, 25 Feb 2026 17:03:06 +0000
Message-ID: <493742.c3960673424@nixpkgs.nixlore.dev>
In-Reply-To: <493742@nixpkgs.nixlore.dev>
References: <493742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493742#issuecomment-3960673424
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAIL: LLVM-Unit :: Support/./SupportTests/7/13 (60809 of 62310)
******************** TEST 'LLVM-Unit :: Support/./SupportTests/7/13' FAILED ********************
Script(shard):
--
GTEST_OUTPUT=json:/nix/var/nix/builds/nix-build-llvm-22.1.0.drv-23264-3539334194/llvm-src-22.1.0/llvm/build/unittests/Support/./SupportTests-LLVM-Unit-21645-7-13.json GTEST_SHUFFLE=0 GTEST_TOTAL_SHARDS=13 GTEST_SHARD_INDEX=7 /nix/var/nix/builds/nix-build-llvm-22.1.0.drv-23264-3539334194/llvm-src-22.1.0/llvm/build/unittests/Support/./SupportTests
--

Script:
--
/nix/var/nix/builds/nix-build-llvm-22.1.0.drv-23264-3539334194/llvm-src-22.1.0/llvm/build/unittests/Support/./SupportTests --gtest_filter=ProgramEnvTest.TestExecuteEmptyEnvironment
--
dyld[89604]: Library not loaded: /nix/store/0hy95fwpal2xf6yvqiw4sx5841gpx4q6-llvm-22.1.0-lib/lib/libLLVM.dylib
  Referenced from: <B76A1FC0-371B-365F-85C9-4A921CAD1DD3> /nix/var/nix/builds/nix-build-llvm-22.1.0.drv-23264-3539334194/llvm-src-22.1.0/llvm/build/unittests/Support/SupportTests
  Reason: tried: '/nix/store/0hy95fwpal2xf6yvqiw4sx5841gpx4q6-llvm-22.1.0-lib/lib/libLLVM.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/0hy95fwpal2xf6yvqiw4sx5841gpx4q6-llvm-22.1.0-lib/lib/libLLVM.dylib' (no such file), '/nix/store/0hy95fwpal2xf6yvqiw4sx5841gpx4q6-llvm-22.1.0-lib/lib/libLLVM.dylib' (no such file)
/nix/var/nix/builds/nix-build-llvm-22.1.0.drv-23264-3539334194/llvm-src-22.1.0/llvm/unittests/Support/ProgramTest.cpp:704: Failure
Expected equality of these values:
  0
  RetCode
    Which is: -2


/nix/var/nix/builds/nix-build-llvm-22.1.0.drv-23264-3539334194/llvm-src-22.1.0/llvm/unittests/Support/ProgramTest.cpp:704
Expected equality of these values:
  0
  RetCode
    Which is: -2



********************
```
