From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Mon, 01 Sep 2025 03:58:29 +0000
Message-ID: <436350.c3240787880@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3240787880
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afaict, there's not a sensible way to minimize that rebuild. Does it matter that ROCM goes to staging?

sorry for subjecting this PR to the jank there :c

~~A CK rebuild may be equivalent to being over our typical limit for staging since it's incredibly resource intensive.~~ I was wrong about this and it should be ok per discussion in https://matrix.to/#/#infra:nixos.org
