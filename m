From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Sat, 27 Sep 2025 16:54:52 +0000
Message-ID: <446105.c3341916583@nixpkgs.nixlore.dev>
In-Reply-To: <446105@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#issuecomment-3341916583
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does someone mind running nixpkgs-review on this PR?

Sure

> Tldr we should decide on the interface

I feel like especially since `torch.compile` is an optional feature and torch is often used in eager mode baking it in has some downsides.

Would it make sense to provide a package that depends on torch + has a shellHook setting up torch's compiler env vars for ease of use without requiring baking in the general case?
