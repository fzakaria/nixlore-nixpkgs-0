From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-version-warning: unstable-2019-08-10 -> 1.1.2
Date: Fri, 29 Aug 2025 06:00:29 +0000
Message-ID: <438141.patch.7ddf4e748d34@nixpkgs.nixlore.dev>
In-Reply-To: <438141@nixpkgs.nixlore.dev>
References: <438141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438141/commits/7ddf4e748d34fbace98a1f52d4e382fb353ec3a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-version-warning/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-version-warning/default.nix b/pkgs/development/python-modules/sphinx-version-warning/default.nix
index f7f2863a3310..500e59448e72 100644
--- a/pkgs/development/python-modules/sphinx-version-warning/default.nix
+++ b/pkgs/development/python-modules/sphinx-version-warning/default.nix
@@ -19,7 +19,7 @@
 # any activity since then.
 buildPythonPackage {
   pname = "sphinx-version-warning";
-  version = "unstable-2019-08-10";
+  version = "1.1.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
