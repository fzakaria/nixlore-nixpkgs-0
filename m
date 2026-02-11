From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kops: modernize
Date: Wed, 11 Feb 2026 21:01:41 +0000
Message-ID: <489533.patch.4ed71b972d68@nixpkgs.nixlore.dev>
In-Reply-To: <489533@nixpkgs.nixlore.dev>
References: <489533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489533/commits/4ed71b972d6836e255e16cf0ffe0eaf8062f8a58
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kops/default.nix        | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 1cc4665d249c..ca9b541a4bb1 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -12,21 +12,21 @@ in
 {
   inherit mkKops;
 
-  kops_1_31 = mkKops rec {
+  kops_1_31 = mkKops (finalAttrs: {
     version = "1.31.0";
     sha256 = "sha256-q9megrNXXKJ/YqP/fjPHh8Oji4dPK5M3HLHa+ufwRAM=";
-    rev = "v${version}";
-  };
+    rev = "v${finalAttrs.version}";
+  });
 
-  kops_1_32 = mkKops rec {
+  kops_1_32 = mkKops (finalAttrs: {
     version = "1.32.1";
     sha256 = "sha256-nQKeTDajtUffPBhPrPuaJ+1XWgLDUltwDQDZHkylys4=";
-    rev = "v${version}";
-  };
+    rev = "v${finalAttrs.version}";
+  });
 
-  kops_1_33 = mkKops rec {
+  kops_1_33 = mkKops (finalAttrs: {
     version = "1.33.0";
     sha256 = "sha256-VnnKWcU83yqsKW54Q1tr99/Ln8ppMyB7GLl70rUFGDY=";
-    rev = "v${version}";
-  };
+    rev = "v${finalAttrs.version}";
+  });
 }
