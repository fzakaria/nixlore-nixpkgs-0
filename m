From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] forgejo-lts: 11.0.14 -> 11.0.15, forgejo: 15.0.2 -> 15.0.3
Date: Wed, 10 Jun 2026 11:47:29 +0000
Message-ID: <530288.r4467435134@nixpkgs.nixlore.dev>
In-Reply-To: <530288@nixpkgs.nixlore.dev>
References: <530288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530288#pullrequestreview-4467435134
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You did not tick the

> - [ ] Allow edits and access to secrets by maintainers

checkbox, so I am not able to amend your PR for you.

Please add the following commit:
```patch
From 3e58ccc97c794c54fdbf65ce7fce041de60e1026 Mon Sep 17 00:00:00 2001
From: Marie Ramlow <me@nycode.dev>
Date: Wed, 10 Jun 2026 07:45:41 +0000
Subject: [PATCH] forgejo: 15.0.2 -> 15.0.3

(cherry picked from commit d897cd29bb77f8958bfca356176dcc1d345d321b)
---
 pkgs/by-name/fo/forgejo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index 9a1a288155a1..e08cf3adb852 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "15.0.2";
-  hash = "sha256-ba5jog6eXY4TTmBblhfVa2LSLPGE1/HPfslIb30b3kk=";
-  npmDepsHash = "sha256-70w39jbMWpuAsbzBC9oFHaUMwshtFDeTSEOXDgFNPmE=";
-  vendorHash = "sha256-I6bGvXBP2K3+Xx9E9DS/AyG6Ilqf/s8VjfBnCmLUHsk=";
+  version = "15.0.3";
+  hash = "sha256-tGZ83TEG6iyZd5mfSuSvVkmUJINWLN661YpOk1+dgbM=";
+  npmDepsHash = "sha256-BZSYjEsjUqMYWu3EUP+K35hqSOniv8Y6ek5bEC2vTPg=";
+  vendorHash = "sha256-z3YTjt+SM9yPCsJdfSQbTpy3vRiXaFV2QMz1y6J6k/Q=";
   lts = false;
   nixUpdateExtraArgs = [
     "--override-filename"
-- 
2.54.0
```
