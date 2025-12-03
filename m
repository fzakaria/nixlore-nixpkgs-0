From: "7karni" <7karni@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/gradle: correction (other _than_)
Date: Wed, 03 Dec 2025 21:22:30 +0000
Message-ID: <467607.patch.2ca71a41956e@nixpkgs.nixlore.dev>
In-Reply-To: <467607@nixpkgs.nixlore.dev>
References: <467607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467607/commits/2ca71a41956e8f0f6f5c2d755ed044fd8e08b452
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5502553557c6aa8eeaac6800369cf2c6646fbbc)
---
 doc/languages-frameworks/gradle.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
index 37e840935689..e2dc35b89190 100644
--- a/doc/languages-frameworks/gradle.section.md
+++ b/doc/languages-frameworks/gradle.section.md
@@ -138,7 +138,7 @@ The update script does the following:
   downstream, non-nixpkgs projects)
 - `data` - path to the dependencies lockfile (can be relative to the
   package, can be absolute). In nixpkgs, it's discouraged to have the
-  lockfiles be named anything other `deps.json`, consider creating
+  lockfiles be named anything other than `deps.json`, consider creating
   subdirectories if your package requires multiple `deps.json` files.
 
 ## Environment {#gradle-environment}
