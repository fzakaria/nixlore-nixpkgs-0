From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Sun, 21 Sep 2025 07:37:28 +0000
Message-ID: <444818.c3315614701@nixpkgs.nixlore.dev>
In-Reply-To: <444818@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818#issuecomment-3315614701
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clang-format-diff.py` and `clang-tidy-diff.py` seems to work, but `run-find-all-symbols.py` fails with:
```
; ./result/bin/run-find-all-symbols.py --help
Traceback (most recent call last):
  File "/nix/store/vgg8x474pj3sv5i9k8rpijpn42fbkjnz-clang-19.1.7-python/share/clang/run-find-all-symbols.py", line 29, in <module>
    import Queue
ModuleNotFoundError: No module named 'Queue'
```
Could you take a look at that?
