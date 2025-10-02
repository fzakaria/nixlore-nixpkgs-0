From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Thu, 02 Oct 2025 15:35:31 +0000
Message-ID: <446105.c3361899121@nixpkgs.nixlore.dev>
In-Reply-To: <446105@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#issuecomment-3361899121
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you elaborate on this please? I can't see any downsides to patching the path to the compiler in torch's source code. Maybe I'm missing something.

Closure bloat if you won't use torch.compile or would provide a different CXX with runtime binding.
