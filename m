From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-pskc: 1.4-unstable-2026-07-18 -> 1.4
Date: Thu, 27 Aug 2026 14:01:05 +0000
Message-ID: <557058.patch.5a1a125a44fe@nixpkgs.nixlore.dev>
In-Reply-To: <557058@nixpkgs.nixlore.dev>
References: <557058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557058/commits/5a1a125a44fea5926a02135dd2aa668a0a068d05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-pskc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-pskc/default.nix b/pkgs/development/python-modules/python-pskc/default.nix
index b6a63e78047f..e75e958d1fd7 100644
--- a/pkgs/development/python-modules/python-pskc/default.nix
+++ b/pkgs/development/python-modules/python-pskc/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "python-pskc";
-  version = "1.4-unstable-2026-07-18";
+  version = "1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
