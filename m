From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Thu, 02 Oct 2025 15:46:20 +0000
Message-ID: <446105.c3361938365@nixpkgs.nixlore.dev>
In-Reply-To: <446105@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#issuecomment-3361938365
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you elaborate on this please? I can't see any downsides to patching the path to the compiler in torch's source code. Maybe I'm missing something.
> 
> Closure bloat if you won't use torch.compile or would provide a different CXX with runtime binding.

Regarding the size of pytorch (and the number of packages/dependencies you usually use alongside it), I'm not sure if adding a compiler is this much bloat.
But I hear the argument. Maybe a smarter solution is possible (based on a shellHook as you mentioned previously).
