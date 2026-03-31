From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/meta: clarify that `lib.sourceTypes.binaryBytecode` includes obfuscated javascript
Date: Tue, 31 Mar 2026 22:22:08 +0000
Message-ID: <505478.patch.f6da10b5b43f@nixpkgs.nixlore.dev>
In-Reply-To: <505478@nixpkgs.nixlore.dev>
References: <505478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505478/commits/f6da10b5b43f2b86f1ac9c948a20b66fbfbbb295
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index fc53dbe37baf..98ac411e380f 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -256,7 +256,7 @@ Code to be executed on a peripheral device or embedded controller, built by a th
 
 ### `lib.sourceTypes.binaryBytecode` {#lib.sourceTypes.binaryBytecode}
 
-Code to run on a VM interpreter or JIT compiled into bytecode by a third party. This includes packages which download Java `.jar` files from another source.
+Code to run on a VM interpreter or JIT compiled into bytecode by a third party. This includes packages which download Java `.jar` files or minified/obfuscated Javascript `.js` files from another source.
 
 ## Software identifiers {#sec-meta-identifiers}
 
