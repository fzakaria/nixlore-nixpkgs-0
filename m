From: "Emilia" <emilia@emilia.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finalmouse-udev-rules: 2025-05-05 -> 2025-08-15
Date: Sat, 23 Aug 2025 16:36:29 +0000
Message-ID: <436236.patch.f8281af2cfa8@nixpkgs.nixlore.dev>
In-Reply-To: <436236@nixpkgs.nixlore.dev>
References: <436236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436236/commits/f8281af2cfa85d1ab666185298ae792c7d786c02
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finalmouse-udev-rules/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
index a2f1e176f87f..d21d8e4bfb53 100644
--- a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
+++ b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "finalmouse-udev-rules";
-  version = "0-unstable-2025-05-05";
+  version = "0-unstable-2025-08-15";
 
   src = fetchFromGitHub {
     owner = "teamfinalmouse";
     repo = "xpanel-linux-permissions";
-    rev = "60c4ed794bd946e467559cc572cf25bb99bf04b6";
-    hash = "sha256-E2xhm+8fFlxgIKjZlAvosLk/KgbmLk01BjK++y8laBc=";
+    rev = "6b200ec39f1fa31edf6648f5ec3d5738c3770530";
+    hash = "sha256-Bo8XBvrUlZe0eVQlNQGb0xuTb+wecipsHwLdZpK0dUQ=";
   };
 
   dontUnpack = true;
