From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tlsh: 4.12.0 -> 4.12.1
Date: Sat, 24 Jan 2026 23:08:10 +0000
Message-ID: <483491.patch.f70fd5421907@nixpkgs.nixlore.dev>
In-Reply-To: <483491@nixpkgs.nixlore.dev>
References: <483491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483491/commits/f70fd5421907a3ea4e62365ef9aecc0398573f64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlsh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tlsh/default.nix b/pkgs/development/python-modules/tlsh/default.nix
index 782e91db3178..48ff6fc0fcaa 100644
--- a/pkgs/development/python-modules/tlsh/default.nix
+++ b/pkgs/development/python-modules/tlsh/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "tlsh";
-  version = "4.12.0";
+  version = "4.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trendmicro";
     repo = "tlsh";
     tag = version;
-    hash = "sha256-Ht4LkcNmxPEvzFHXeS/XhPt/xo+0sE4RBcLCn9N/zwE=";
+    hash = "sha256-bR4598ZA7SDGInyxxjtBsttv+4XpZ+iqM7YAjlejdcU=";
   };
 
   patches = [
