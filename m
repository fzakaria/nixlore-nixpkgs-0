From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix-diff: 1.2.0 -> 1.4.1
Date: Tue, 10 Mar 2026 14:16:15 +0000
Message-ID: <498259.c4031718136@nixpkgs.nixlore.dev>
In-Reply-To: <498259@nixpkgs.nixlore.dev>
References: <498259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498259#issuecomment-4031718136
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait, is the tag `v1.4.0` on `lix-diff` not being `main`/`d7ed019`/`feat: return_code` intended? i don't get it ;-; every other tag in the repo is a commit in `main` except this one

this is the diff between them (`git diff main v1.4.0`):
```diff
diff --git a/src/diff.rs b/src/diff.rs
index 76bd44b..986f2c6 100644
--- a/src/diff.rs
+++ b/src/diff.rs
@@ -14,6 +14,11 @@ pub struct PackageExtra {
     base_package: Package,
 }
 
+#[derive(Debug)]
+pub struct PackageListDiffBuilder {
+    all: Vec<PackageExtra>,
+}
+
 #[derive(Debug)]
 pub struct PackageListDiff {
     all: Vec<PackageExtra>,
```
