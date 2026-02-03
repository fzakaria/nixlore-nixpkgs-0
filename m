From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_libgbm_25.1.0_=E2=86=92_25.3.4?=
Date: Tue, 03 Feb 2026 20:48:01 +0000
Message-ID: <486674.c3843584462@nixpkgs.nixlore.dev>
In-Reply-To: <486674@nixpkgs.nixlore.dev>
References: <486674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486674#issuecomment-3843584462
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned [previously](https://github.com/NixOS/nixpkgs/issues/269419#issuecomment-3763993849), this is not the issue. The libgbm your QEMU depends on is just a dynamic loader, which loads the libgbm from the Mesa build installed in your system, as the two _have_ to match exactly, otherwise things break in horrible ways. I don't know what the cause of your actual issue is, but it's not this.
