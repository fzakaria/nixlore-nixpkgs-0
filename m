From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygltf: 2.9.7 -> 3.0.0
Date: Sun, 29 Mar 2026 19:05:35 +0000
Message-ID: <504743.rc3006634741@nixpkgs.nixlore.dev>
In-Reply-To: <504743.rc3006630249@nixpkgs.nixlore.dev>
References: <504743@nixpkgs.nixlore.dev> <504743.rc3006630249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504743#discussion_r3006634741
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix

with this, the package build, and:
```
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash VERBOSE=y test
Running tests...
/nix/store/q800b7nrqa8csf2gcds2i83w1icsda5w-cmake-4.1.2/bin/ctest 
Test project /build/source/build
    Start 1: tester
    Start 2: tester_customjson
    Start 3: tester_intensive_customjson
1/3 Test #3: tester_intensive_customjson ......   Passed    0.00 sec
2/3 Test #2: tester_customjson ................   Passed    0.11 sec
3/3 Test #1: tester ...........................   Passed    0.12 sec

100% tests passed, 0 tests failed out of 3

Total Test time (real) =   0.12 sec
