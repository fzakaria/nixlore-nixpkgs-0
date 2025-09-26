From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Fri, 26 Sep 2025 23:04:30 +0000
Message-ID: <446105.c3340739390@nixpkgs.nixlore.dev>
In-Reply-To: <446105@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#issuecomment-3340739390
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing, per our tests this error "never has been", because we explicitly expose the compiler in the test environment:

https://github.com/NixOS/nixpkgs/blob/2f457ebb152cd4eb72faf0eb46adfedcb2c8ae73/pkgs/development/python-modules/torch/tests/mk-torch-compile-check.nix#L15-L20

Tldr we should decide on the interface
