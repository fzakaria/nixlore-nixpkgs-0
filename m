From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Build_failure:_rocmPackages.{hipblaslt,composable=5Fkernel,?= =?utf-8?q?=E2=80=A6}_due_to_GCC_15_update_and_glibcxx_assert_in_device_co?= =?utf-8?q?de?=
Date: Mon, 08 Dec 2025 07:44:15 +0000
Message-ID: <468809.c3625437523@nixpkgs.nixlore.dev>
In-Reply-To: <468809@nixpkgs.nixlore.dev>
References: <468809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468809#issuecomment-3625437523
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this in my fork since a while ago:
https://github.com/NixOS/nixpkgs/commit/b888b9d9e0e1a3891c8823110ffaed84ad5a2351
There are llvm PRs:
https://www.github.com/llvm/llvm-project/pull/136133
https://www.github.com/llvm/llvm-project/pull/144886
and another issue from rocm:
https://www.github.com/ROCm/composable_kernel/issues/2887

Thought I can't quite remember all the details at this point.
