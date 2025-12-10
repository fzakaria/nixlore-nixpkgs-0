From: "shirok1" <shirok1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-fhsenv-bubblewrap:_fix_/usr/lib_to_point_?= =?utf-8?q?to_/usr/lib32_on_i686-=E2=80=A6?=
Date: Wed, 10 Dec 2025 13:28:41 +0000
Message-ID: <468536.c3637092737@nixpkgs.nixlore.dev>
In-Reply-To: <468536@nixpkgs.nixlore.dev>
References: <468536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468536#issuecomment-3637092737
X-GitHub-Login: shirok1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a workaround for package maintainer for the breakage of buildFHSEnv on aarch64-linux? btw I think the `throw` might should have been gated behind `multiArch`
