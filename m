From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Thu, 25 Sep 2025 17:49:20 +0000
Message-ID: <446105.c3335245446@nixpkgs.nixlore.dev>
In-Reply-To: <446105@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#issuecomment-3335245446
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems wrong for darwin. If darwin supports torch.compile this should probably be clang. If it doesn't it could be skipped entirely.

Probably adds an unnecessary dep on gcc for ROCm which should be ending up with CXX=clang++ in env and using ROCm's clang. Haven't confirmed, going from what I remember.
