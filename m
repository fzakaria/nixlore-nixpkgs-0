From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python314Packages.rumps: fix version date
Date: Fri, 07 Aug 2026 01:26:25 +0000
Message-ID: <550063.patch.fe7ccae2488a@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/fe7ccae2488a0246733cef73d7f8dfd08eee22ea
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jaredks/rumps/commit/8730e7cff5768dfabecff478c0d5e3688862c1c6 was made at 2024-04-02
---
 pkgs/development/python-modules/rumps/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rumps/default.nix b/pkgs/development/python-modules/rumps/default.nix
index 8086015b8d86..93e6a0bda32d 100644
--- a/pkgs/development/python-modules/rumps/default.nix
+++ b/pkgs/development/python-modules/rumps/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "rumps";
-  version = "unstable-2025-02-02";
+  version = "unstable-2024-04-02";
   pyproject = true;
 
   src = fetchFromGitHub {
