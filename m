From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] utterly-nord-plasma: 3.2->3.3
Date: Sun, 24 May 2026 08:57:46 +0000
Message-ID: <523571.patch.1cc0e9f84a25@nixpkgs.nixlore.dev>
In-Reply-To: <523571@nixpkgs.nixlore.dev>
References: <523571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523571/commits/1cc0e9f84a256b73e41e104089bf213880124127
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utterly-nord-plasma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ut/utterly-nord-plasma/package.nix b/pkgs/by-name/ut/utterly-nord-plasma/package.nix
index d08902fe2ece..e06577c6f6b4 100644
--- a/pkgs/by-name/ut/utterly-nord-plasma/package.nix
+++ b/pkgs/by-name/ut/utterly-nord-plasma/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "utterly-nord-plasma";
-  version = "3.2";
+  version = "3.3";
 
   src = fetchFromGitHub {
     owner = "HimDek";
     repo = "utterly-nord-plasma";
-    rev = "e513b4dfeddd587a34bfdd9ba6b1d1eac8ecadf5";
-    hash = "sha256-moLgBFR+BgoiEBzV3y/LA6JZfLHrG1weL1+h8LN9ztA=";
+    rev = "ae0de9d555b518226627b2d10ee5df4a18073c60";
+    hash = "sha256-lXX7Gk2QYyMP96qbYdHtommW0DM1DUK03cti1gAeBBc=";
   };
 
   dontWrapQtApps = true;
