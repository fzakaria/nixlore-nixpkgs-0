From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llfuse breaks with fuse3
Date: Tue, 19 May 2026 16:53:02 +0000
Message-ID: <522000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522000
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fuse2 will be dropped in https://github.com/NixOS/nixpkgs/pull/521536. to facilitate this, we are migrating as many packages as possible to fuse3. Unfortunately, it looks as though llfuse hard depends on fuse2 ([1](https://github.com/python-llfuse/python-llfuse/issues/33)) ([2](https://github.com/python-llfuse/python-llfuse/issues/93))

do either of you see a solution? Is it okay if llfuse is dropped in favor of pyfuse3?

@bjornfor @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522000
