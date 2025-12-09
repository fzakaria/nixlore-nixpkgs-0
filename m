From: "Dawid Dziurla" <dawidd0811@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molecule-plugins: drop maintainership
Date: Tue, 09 Dec 2025 14:46:54 +0000
Message-ID: <469309.patch.9b3a519d3678@nixpkgs.nixlore.dev>
In-Reply-To: <469309@nixpkgs.nixlore.dev>
References: <469309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469309/commits/9b3a519d36782e60881802507125d18d9963da1b
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/molecule/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/molecule/plugins.nix b/pkgs/development/python-modules/molecule/plugins.nix
index 3d98ecd03980..18966476a3a1 100644
--- a/pkgs/development/python-modules/molecule/plugins.nix
+++ b/pkgs/development/python-modules/molecule/plugins.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Collection on molecule plugins";
     homepage = "https://github.com/ansible-community/molecule-plugins";
-    maintainers = with maintainers; [ dawidd6 ];
+    maintainers = [ ];
     license = licenses.mit;
   };
 }
