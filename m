From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipboard-jh: fix build by pinning gcc15stdenv
Date: Sat, 03 Oct 2026 16:18:54 +0000
Message-ID: <569550.c5971003078@nixpkgs.nixlore.dev>
In-Reply-To: <569550@nixpkgs.nixlore.dev>
References: <569550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569550#issuecomment-5971003078
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would a compile flag like `-std=c++17` or `-std=gnu++17 perhaps work instead?

No, don't think so
```
clipboard-jh> The no-dev option is deprecated.  Use -Wno-author instead.
clipboard-jh> -- The CXX compiler identification is unknown
clipboard-jh> -- The C compiler identification is unknown
clipboard-jh> -- Detecting CXX compiler ABI info
clipboard-jh> -- Detecting CXX compiler ABI info - failed
clipboard-jh> -- Check for working CXX compiler: /nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/g++
clipboard-jh> -- Check for working CXX compiler: /nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/g++ - broken
```
