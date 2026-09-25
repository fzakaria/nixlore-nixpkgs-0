From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] isl: adopt
Date: Fri, 25 Sep 2026 18:06:23 +0000
Message-ID: <566920.patch.00ee06cf3db8@nixpkgs.nixlore.dev>
In-Reply-To: <566920@nixpkgs.nixlore.dev>
References: <566920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566920/commits/00ee06cf3db8d565ac8ff663df7670f42a509da7
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c223283a0fe87aeb7d0c6f68703fa8f3bcf5ef26)
---
 pkgs/development/libraries/isl/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 8988e8faf982..5038c31e6fd4 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -49,5 +49,6 @@ stdenv.mkDerivation {
     license = lib.licenses.lgpl21;
     description = "Library for manipulating sets and relations of integer points bounded by linear constraints";
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ coolcuber ];
   };
 }
