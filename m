From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.invisible-watermark: 0.2.0 -> 0.1.5
Date: Sun, 24 Aug 2025 23:40:42 +0000
Message-ID: <436607.patch.05a0c8e4474d@nixpkgs.nixlore.dev>
In-Reply-To: <436607@nixpkgs.nixlore.dev>
References: <436607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436607/commits/05a0c8e4474d28ed63c8834592d15f22d7d37911
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/invisible-watermark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/invisible-watermark/default.nix b/pkgs/development/python-modules/invisible-watermark/default.nix
index 00ca42d94b22..8bbcbecb1f1f 100644
--- a/pkgs/development/python-modules/invisible-watermark/default.nix
+++ b/pkgs/development/python-modules/invisible-watermark/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "invisible-watermark";
-  version = "0.2.0";
+  version = "0.1.5";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
