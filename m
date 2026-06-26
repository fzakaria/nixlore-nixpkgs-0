From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/tests/misc: use `x86_64-freebsd` instead of `x86_64-darwin`
Date: Fri, 26 Jun 2026 06:59:12 +0000
Message-ID: <535512.patch.af8b1be8bb39@nixpkgs.nixlore.dev>
In-Reply-To: <535512@nixpkgs.nixlore.dev>
References: <535512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535512/commits/af8b1be8bb39ede9c21caa9f79409dc9c1f1edb3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 6c254cae232b..4223f517b839 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -4687,7 +4687,7 @@ runTests {
   };
 
   testPlatformMatchNoMatch = {
-    expr = meta.platformMatch { system = "x86_64-darwin"; } "x86_64-linux";
+    expr = meta.platformMatch { system = "x86_64-freebsd"; } "x86_64-linux";
     expected = false;
   };
 
