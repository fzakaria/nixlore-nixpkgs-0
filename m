From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple-sdk_27: init at 27.0
Date: Thu, 17 Sep 2026 16:51:11 +0000
Message-ID: <564039.c5718094223@nixpkgs.nixlore.dev>
In-Reply-To: <564039@nixpkgs.nixlore.dev>
References: <564039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564039#issuecomment-5718094223
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output on macOS 15 of `apple-sdk_27-test`:
```text
:(
```
Output of the same test, with `(darwinMinVersionHook "27.0")` added to the build inputs:
```text
dyld[73571]: Symbol not found: _dup3
  Referenced from: <ED5AEE15-C1FE-3ED1-B51F-21271D8CDAE1> /nix/store/inj6hls68id58ib8abkr4llfv693lc0p-apple-sdk_27-test/bin/apple-sdk_27-test (built for macOS 27.0 which is newer than running OS)
  Expected in:     <9500400E-A2EC-33F9-B76B-9830E022777A> /usr/lib/libSystem.B.dylib
zsh: abort      result/bin/apple-sdk_27-test
```
