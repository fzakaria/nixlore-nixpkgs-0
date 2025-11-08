From: "Zen Dignan" <zen@dignan.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] licenses: add babble1
Date: Sat, 08 Nov 2025 20:44:23 +0000
Message-ID: <459868.patch.4cdc11093181@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868/commits/4cdc11093181bfb25c77322554f5aa8a0c0bdc96
X-GitHub-Login: ZenIsBestWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 7a594d9d26f0..ad781c17a2db 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -172,6 +172,13 @@ lib.mapAttrs mkLicense (
       fullName = "Apache License 2.0";
     };
 
+    babble1 = {
+      fullName = "Babble Software Distribution License 1.0";
+      url = "https://raw.githubusercontent.com/Project-Babble/Baballonia/b8eb227f9e2da9f7cbf7d673c8549f8a0bb60620/LICENSE";
+      free = false;
+      redistributable = true;
+    };
+
     baekmuk = {
       spdxId = "Baekmuk";
       fullName = "Baekmuk License";
