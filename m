From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.badldap: 0.7.1-unstable-2025-10-28 -> 0.5.10
Date: Fri, 07 Nov 2025 13:02:35 +0000
Message-ID: <459449.patch.988174042fff@nixpkgs.nixlore.dev>
In-Reply-To: <459449@nixpkgs.nixlore.dev>
References: <459449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459449/commits/988174042fffbe9701367d6607d897b9ff693e3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/badldap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/badldap/default.nix b/pkgs/development/python-modules/badldap/default.nix
index 290c57b6e9e1..891cb3f23809 100644
--- a/pkgs/development/python-modules/badldap/default.nix
+++ b/pkgs/development/python-modules/badldap/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage {
   pname = "badldap";
-  version = "0.7.1-unstable-2025-10-28";
+  version = "0.5.10";
   pyproject = true;
 
   src = fetchFromGitHub {
