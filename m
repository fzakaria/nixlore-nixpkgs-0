From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] isl: adopt
Date: Thu, 24 Sep 2026 21:16:22 +0000
Message-ID: <566647.patch.c223283a0fe8@nixpkgs.nixlore.dev>
In-Reply-To: <566647@nixpkgs.nixlore.dev>
References: <566647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566647/commits/c223283a0fe87aeb7d0c6f68703fa8f3bcf5ef26
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 232057fe03e7..a46eba23f0e5 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -51,5 +51,6 @@ stdenv.mkDerivation {
     license = lib.licenses.lgpl21;
     description = "Library for manipulating sets and relations of integer points bounded by linear constraints";
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ coolcuber ];
   };
 }
