From: "Paul Menhart" <paul@menhart.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: update pkgs path in README
Date: Mon, 20 Oct 2025 13:01:40 +0000
Message-ID: <453858.patch.38025a8756c2@nixpkgs.nixlore.dev>
In-Reply-To: <453858@nixpkgs.nixlore.dev>
References: <453858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453858/commits/38025a8756c2767f3ef5a53d0cae60b2320ae760
X-GitHub-Login: punsii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/sage/README.md b/pkgs/by-name/sa/sage/README.md
index 94a9b0b6bc29..80e09a0d8616 100644
--- a/pkgs/by-name/sa/sage/README.md
+++ b/pkgs/by-name/sa/sage/README.md
@@ -26,7 +26,7 @@ Then make the needed changes and generate a patch with `git diff`:
 
 ```
 [user@localhost ~]$ <make changes>
-[user@localhost ~]$ git diff -u > /path/to/nixpkgs/pkgs/applications/science/math/sage/patches/name-of-patch.patch
+[user@localhost ~]$ git diff -u > /path/to/nixpkgs/pkgs/by-name/sa/sage/patches/name-of-patch.patch
 ```
 
 Now just add the patch to `sage-src.nix` and test your changes. If they fix the problem, submit a PR upstream (refer to sages [Developer's Guide](http://doc.sagemath.org/html/en/developer/index.html) for further details).
