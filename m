From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-editor: 1.0.4-unstable-2023-10-11 -> 1.0.4
Date: Fri, 29 Aug 2025 18:47:00 +0000
Message-ID: <438348.patch.20ebb9bead6c@nixpkgs.nixlore.dev>
In-Reply-To: <438348@nixpkgs.nixlore.dev>
References: <438348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438348/commits/20ebb9bead6c0f1ffb1f4c5c63827784d4a527e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-editor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-editor/default.nix b/pkgs/development/python-modules/python-editor/default.nix
index 21ae55ef6701..8e3fde5cce16 100644
--- a/pkgs/development/python-modules/python-editor/default.nix
+++ b/pkgs/development/python-modules/python-editor/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage {
   pname = "python-editor";
-  version = "1.0.4-unstable-2023-10-11";
+  version = "1.0.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
