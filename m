From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.20.1 -> 4.22.0
Date: Tue, 16 Jun 2026 13:40:07 +0000
Message-ID: <531384.c4719380432@nixpkgs.nixlore.dev>
In-Reply-To: <531384@nixpkgs.nixlore.dev>
References: <531384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531384#issuecomment-4719380432
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine on aarch64-darwin, but fails to run;
```
Termination Reason:    Namespace DYLD, Code 1 Library missing
Library not loaded: @rpath/libQTagEdit.dylib
Referenced from: <EAF43EC6-C60B-3B21-80CB-E71F2234733B> /Volumes/VOLUME/*/mudlet.app/Contents/MacOS/.mudlet-wrapped
Reason: tried: '/libQTagEdit.dylib' (no such file), '/nix/store/wl1s56b19wmwfpj6ia5c9ac3cxsmqj0g-mudlet-4.21.0/Applications/mudlet.app/Contents/MacOS/libQTagEdit.dylib' (no such file), '/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/resource-root/lib/darwin/libQTagEdit.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/resource-root/lib/darwin/libQTagEdit.dylib' (no such file), '/nix/store/wl1s56b19wmwfpj6ia5c9ac3cxsmqj0g-mudlet-4.21.0/Applications/mudlet.app/Contents/MacOS/libQTagEdit.dylib' (no such file), '/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/resource-root/lib/darwin/libQTagEdit.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/l32bv33wqwkj2l1y8dp5x6h9r
(terminated at launch; ignore backtrace)
```
