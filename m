From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pip-tools: 7.5.1-unstable-2025-11-08 -> 7.5.2
Date: Mon, 05 Jan 2026 05:25:19 +0000
Message-ID: <477043.patch.2afab15e0ff8@nixpkgs.nixlore.dev>
In-Reply-To: <477043@nixpkgs.nixlore.dev>
References: <477043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477043/commits/2afab15e0ff868757a75205a284e422d039a4673
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 0554f3ed8d68..fa82c79fe924 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "pip-tools";
-  version = "7.5.1-unstable-2025-11-08";
+  version = "7.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
