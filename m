From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/language-framework/rust: better suggestion for missing Cargo.lock file
Date: Thu, 06 Aug 2026 10:35:53 +0000
Message-ID: <549835.patch.3f5d67d973fe@nixpkgs.nixlore.dev>
In-Reply-To: <549835@nixpkgs.nixlore.dev>
References: <549835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549835/commits/3f5d67d973fe0eb7d0cbddd182ca5f0eb41f00f4
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index f6d798ff6cee..5217bd14a5db 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -169,7 +169,7 @@ a `Cargo.lock` file to `src`. A straightforward solution is to use:
 ```nix
 {
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    install -m 644 ${./Cargo.lock} Cargo.lock
   '';
 }
 ```
