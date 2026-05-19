From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rar2fs fails to build with fuse3
Date: Tue, 19 May 2026 11:46:20 +0000
Message-ID: <521908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521908
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fuse2  will be dropped in #521536. to facilitate this, we are migrating as many packages as possible to fuse3. Unfortunately, it looks as though rar2fs hard depends on fuse2 ([1](https://github.com/hasse69/rar2fs/blob/master/configure.ac#L336)) ([2 (see comments)](https://aur.archlinux.org/packages/rar2fs?O=10))

do either of you see a solution? Is it okay if rar2fs is dropped?

@wegank @kraem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521908
