From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Thu, 25 Sep 2025 23:59:29 +0000
Message-ID: <446105.c3336281502@nixpkgs.nixlore.dev>
In-Reply-To: <446105@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#issuecomment-3336281502
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can ignore my earlier comment about turning this off for ROCm, ROCm specific compilation goes via https://github.com/pytorch/pytorch/blob/ff2f319e6e7fb09dd4f39cbf688e3702d6247d28/torch/_inductor/codegen/rocm/compile_command.py#L109C5-L124 to look for ROCm clang
