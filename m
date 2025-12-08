From: "monke0192" <monke0192@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-fhsenv-bubblewrap:_fix_/usr/lib_to_point_?= =?utf-8?q?to_/usr/lib32_on_i686-=E2=80=A6?=
Date: Mon, 08 Dec 2025 23:08:51 +0000
Message-ID: <468536.c3629408294@nixpkgs.nixlore.dev>
In-Reply-To: <468536@nixpkgs.nixlore.dev>
References: <468536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468536#issuecomment-3629408294
X-GitHub-Login: monke0192
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What should we do with the remaining platforms like `aarch64-linux`? I'm not able get a FHS environment on them since `defaultLib` does not include it.
