From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: Fix propagatedBuildOutputs and structuredAttrs
Date: Tue, 25 Aug 2026 15:05:10 +0000
Message-ID: <553979.c5412440684@nixpkgs.nixlore.dev>
In-Reply-To: <553979@nixpkgs.nixlore.dev>
References: <553979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553979#issuecomment-5412440684
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1.98 not compiling on macOS

i have the same issue with rust 1.98 on darwin earlier today, seems like something wrong with dynamic library

```
'/usr/lib/libLLVM.dylib' (no such file, not in dyld cache)
```
