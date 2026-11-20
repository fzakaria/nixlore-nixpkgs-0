From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_LibreSSL:_4.3.4_=E2=86=92_4.3.5,_4.4.0_?= =?utf-8?q?=E2=86=92_4.4.1?=
Date: Fri, 20 Nov 2026 01:07:34 +0000
Message-ID: <590505.r5986000268@nixpkgs.nixlore.dev>
In-Reply-To: <590505@nixpkgs.nixlore.dev>
References: <590505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590505#pullrequestreview-5986000268
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

read through the upstream diff, looks small and well-scoped. built `libressl_4_3`, `libressl_4_4`, and `netcat` on x86_64-linux, aarch64-linux, and aarch64-darwin. all build fine. also built a few assorted revdeps of `libressl` on x86_64-linux, which build fine.

merging this quickly so we don't lose extra builds on current staging-next. hopefully that's fine with you.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
