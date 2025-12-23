From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2025-12-14 -> 0-unstable-2025-12-17
Date: Tue, 23 Dec 2025 17:51:05 +0000
Message-ID: <473633.patch.9fd560d96f8a@nixpkgs.nixlore.dev>
In-Reply-To: <473633@nixpkgs.nixlore.dev>
References: <473633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473633/commits/9fd560d96f8a8e0ab0eaad5f943f7bd7b120dcb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index 90fd7bb175d6..d4302fe99b4c 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "nu_scripts";
-  version = "0-unstable-2025-12-14";
+  version = "0-unstable-2025-12-17";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nu_scripts";
-    rev = "a67d490237d30d2cce6c0a19f422b822aa40f77c";
-    hash = "sha256-rY+c9Fiqs4/gUWBPWnzkxR7KJxSO9soKO4Fokar17Ug=";
+    rev = "4af008a317185b4e247bdb13002dbc074e98b60c";
+    hash = "sha256-KsS3Brtt9tXKpogXdGQJK6QfJq3tbGnyU/ydVaYggE4=";
   };
 
   installPhase = ''
