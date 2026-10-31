From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yangson: 1.7.8 -> 1.7.9
Date: Sat, 31 Oct 2026 07:12:18 +0000
Message-ID: <581287.patch.5a2add34b386@nixpkgs.nixlore.dev>
In-Reply-To: <581287@nixpkgs.nixlore.dev>
References: <581287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581287/commits/5a2add34b386433624aef8c8974a96cb3dba46c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yangson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yangson/default.nix b/pkgs/development/python-modules/yangson/default.nix
index c43c1b80d7bb..c95fa60e95a2 100644
--- a/pkgs/development/python-modules/yangson/default.nix
+++ b/pkgs/development/python-modules/yangson/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "yangson";
-  version = "1.7.8";
+  version = "1.7.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CZ-NIC";
     repo = "yangson";
     tag = version;
-    hash = "sha256-otvKjMsH2A4Zxs1ZeafTSDNUroSmxzOhw8P+V13uN88=";
+    hash = "sha256-XjB17HoWaZr7X72BZs/PyQh8qPidLGglNp8g9xW5fFM=";
   };
 
   build-system = [ poetry-core ];
