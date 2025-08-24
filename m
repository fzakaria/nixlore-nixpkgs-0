From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graphite-web: 1.1.10-unstable-2025-02-24 -> 1.2.1-pre1
Date: Sun, 24 Aug 2025 16:20:09 +0000
Message-ID: <436515.patch.6ec60a763404@nixpkgs.nixlore.dev>
In-Reply-To: <436515@nixpkgs.nixlore.dev>
References: <436515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436515/commits/6ec60a763404417ff11afe1569884d5a5c9176e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphite-web/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index 19bf7f0fb368..e67408db4772 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage {
   pname = "graphite-web";
-  version = "1.1.10-unstable-2025-02-24";
+  version = "1.2.1-pre1";
   pyproject = true;
 
   src = fetchFromGitHub {
