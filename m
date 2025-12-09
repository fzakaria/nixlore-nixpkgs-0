From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_22.0.0-unstable-2025-11-30_?= =?utf-8?q?->_22.0.0-unstable-2025-=E2=80=A6?=
Date: Tue, 09 Dec 2025 10:19:24 +0000
Message-ID: <468865.c3631439753@nixpkgs.nixlore.dev>
In-Reply-To: <468865@nixpkgs.nixlore.dev>
References: <468865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468865#issuecomment-3631439753
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it no longer exists and that's why the deletion of it fails. But you could also make it an `rm -f` so that it gets deleted if it's there, or just drop the deletion entirely (at the expense of having another binary lying around). Either method avoids increasing the amount of nixpkgs wiring.
