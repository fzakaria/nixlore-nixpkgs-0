From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hours: 0.5.0 -> 0.6.0
Date: Sat, 20 Sep 2025 07:43:57 +0000
Message-ID: <444556.patch.0fa9d47aa30e@nixpkgs.nixlore.dev>
In-Reply-To: <444556@nixpkgs.nixlore.dev>
References: <444556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444556/commits/0fa9d47aa30ecf075f1f1f002a47a9822c9769bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hours/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/hours/package.nix b/pkgs/by-name/ho/hours/package.nix
index 48c2ab726889..4373a7c6b890 100644
--- a/pkgs/by-name/ho/hours/package.nix
+++ b/pkgs/by-name/ho/hours/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "hours";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "dhth";
     repo = "hours";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B9M02THTCrr7ylbbflpkpTFMuoIwV2O0PQKOKbyxYPg=";
+    hash = "sha256-z1VHvzUQJoZeSuc1LpTw+z3XCFRJqNU+GIWwlAEXl1o=";
   };
 
-  vendorHash = "sha256-5lhn0iTLmXUsaedvtyaL3qWLosmQaQVq5StMDl7pXXI=";
+  vendorHash = "sha256-Sim17RybSM92H6OP0Od9gH/wqa+5cd4Lmli6Na8RDJk=";
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
