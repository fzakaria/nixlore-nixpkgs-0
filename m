From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.11.0 -> 24.11.1
Date: Fri, 14 Nov 2025 08:00:38 +0000
Message-ID: <460791.c3531441051@nixpkgs.nixlore.dev>
In-Reply-To: <460791@nixpkgs.nixlore.dev>
References: <460791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460791#issuecomment-3531441051
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed to build on ofborg for x86_64-darwin:
```
dyld[18523]: Symbol not found: __ZNSt3__122__libcpp_verbose_abortEPKcz
  Referenced from: <66A1E701-1C1E-314F-98E0-D70D8B2E87DE> /nix/store/fiqwmssrckxbz4yif0bzpbgrj6jak7in-clang-21.1.2-lib/lib/libclang-cpp.dylib (built for macOS 14.0 which is newer than running OS)
  Expected in:     <5C425EA0-066D-38B9-9DB4-8D3885D78B6B> /usr/lib/libc++.1.dylib
/nix/store/byd2xnp55dlbhq1n4kkzhb4amplns3ic-clang-wrapper-21.1.2/bin/clang++: line 277: 18523 Abort trap: 6              /nix/store/lb33zpzzl0k8fbfiwxlrki3zpb78dqca-clang-21.1.2/bin/clang++ "@$responseFile"
```
Is that expected?
