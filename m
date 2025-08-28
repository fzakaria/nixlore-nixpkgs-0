From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypresence: 4.3.0-unstable-2025-03-27 -> 4.6.1
Date: Thu, 28 Aug 2025 23:57:19 +0000
Message-ID: <438068.patch.1e59258a8b84@nixpkgs.nixlore.dev>
In-Reply-To: <438068@nixpkgs.nixlore.dev>
References: <438068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438068/commits/1e59258a8b845662d9426e1d57c9237206c4ffce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypresence/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pypresence/default.nix b/pkgs/development/python-modules/pypresence/default.nix
index 799ba2e0be03..858524f958d6 100644
--- a/pkgs/development/python-modules/pypresence/default.nix
+++ b/pkgs/development/python-modules/pypresence/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage {
   pname = "pypresence";
-  version = "4.3.0-unstable-2025-03-27";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
