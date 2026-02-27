From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.1.1_=E2=86=92_7.2.0?=
Date: Fri, 27 Feb 2026 05:27:51 +0000
Message-ID: <484525.c3970882647@nixpkgs.nixlore.dev>
In-Reply-To: <484525@nixpkgs.nixlore.dev>
References: <484525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484525#issuecomment-3970882647
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confusingly, the ROCm 7.1 branch *never* suffered from that LLVM regression: https://github.com/ROCm/llvm-project/commit/579872b15e465e5d9480aad0c82ab1724d1a546e has been in the 7.1 branch since **last year**. Why 7.1 had the revert and 7.2 didn't is a mystery left for AMD's release engineers to explain. Noted this [on the llama-cpp issue](https://github.com/ggml-org/llama.cpp/issues/17917#issuecomment-3904854642), don't think anyone caught why.

Unrelatedly, I was just laid off so I'll have ample time to work on the 7.2 bump.
