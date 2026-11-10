From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.qtkeychain: 0.17.0 -> 0.18.0
Date: Tue, 10 Nov 2026 17:46:07 +0000
Message-ID: <586280.patch.2f03b7bfd5eb@nixpkgs.nixlore.dev>
In-Reply-To: <586280@nixpkgs.nixlore.dev>
References: <586280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586280/commits/2f03b7bfd5ebaa460b1169276e761ecbb7ad6393
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtkeychain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
index 5bdf969bb9e8..4573495a9783 100644
--- a/pkgs/development/libraries/qtkeychain/default.nix
+++ b/pkgs/development/libraries/qtkeychain/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qtkeychain";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "frankosterfeld";
     repo = "qtkeychain";
     rev = version;
-    hash = "sha256-6Aw+hy3WCTr3iEiZns7aH82nkVSG/KMqEA2LE0XZ7Zo=";
+    hash = "sha256-w24onP87qtV8/KQkK6iKEOYv4DwR4G8daJQ/PU/yXo4=";
   };
 
   dontWrapQtApps = true;
