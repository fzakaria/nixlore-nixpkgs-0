From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kerbad: 0.5.6-unstable-2025-10-07 -> 0.4.4
Date: Fri, 07 Nov 2025 13:20:20 +0000
Message-ID: <459452.patch.bb1615e92206@nixpkgs.nixlore.dev>
In-Reply-To: <459452@nixpkgs.nixlore.dev>
References: <459452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459452/commits/bb1615e922067ab1b52a8c65f317f856b46f5089
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kerbad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kerbad/default.nix b/pkgs/development/python-modules/kerbad/default.nix
index 68e87dcd6dff..78acdd0f4bc6 100644
--- a/pkgs/development/python-modules/kerbad/default.nix
+++ b/pkgs/development/python-modules/kerbad/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage {
   pname = "kerbad";
-  version = "0.5.6-unstable-2025-10-07";
+  version = "0.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
