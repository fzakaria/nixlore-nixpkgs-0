From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libipld: fix meta.changelog
Date: Wed, 24 Dec 2025 23:18:58 +0000
Message-ID: <473951.patch.71d5640bfff9@nixpkgs.nixlore.dev>
In-Reply-To: <473951@nixpkgs.nixlore.dev>
References: <473951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473951/commits/71d5640bfff9b1417d94ea6cb6ef5f86d79318b7
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libipld/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libipld/default.nix b/pkgs/development/python-modules/libipld/default.nix
index b73571391af7..8972077b4839 100644
--- a/pkgs/development/python-modules/libipld/default.nix
+++ b/pkgs/development/python-modules/libipld/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage rec {
   meta = {
     description = "Fast Python library to work with IPLD: DAG-CBOR, CID, CAR, multibase";
     homepage = "https://github.com/MarshalX/python-libipld";
-    changelog = "https://github.com/MarshalX/python-libipld/blob/v${version}/CHANGES.md";
+    changelog = "https://github.com/MarshalX/python-libipld/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ vji ];
   };
