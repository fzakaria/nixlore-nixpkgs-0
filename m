From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Build_failure:_rocmPackages.{hipblaslt,composable=5Fkernel,?= =?utf-8?q?=E2=80=A6}_due_to_GCC_15_update_and_glibcxx_assert_in_device_co?= =?utf-8?q?de?=
Date: Mon, 08 Dec 2025 08:06:44 +0000
Message-ID: <468809.c3625531498@nixpkgs.nixlore.dev>
In-Reply-To: <468809@nixpkgs.nixlore.dev>
References: <468809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468809#issuecomment-3625531498
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. Backporting the LLVM change to add a device version of `__glibcxx_assert_fail` seems reasonable.
