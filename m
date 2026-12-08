From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inputplumber: 0.85.0 -> 0.86.0
Date: Tue, 08 Dec 2026 09:53:18 +0000
Message-ID: <599150.patch.cc17f469b921@nixpkgs.nixlore.dev>
In-Reply-To: <599150@nixpkgs.nixlore.dev>
References: <599150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599150/commits/cc17f469b921cbb2a14cd52f7fd2b48fe9622000
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inputplumber/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inputplumber/package.nix b/pkgs/by-name/in/inputplumber/package.nix
index a9026ecccdd5..917b5c62147d 100644
--- a/pkgs/by-name/in/inputplumber/package.nix
+++ b/pkgs/by-name/in/inputplumber/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inputplumber";
-  version = "0.85.0";
+  version = "0.86.0";
 
   src = fetchFromGitHub {
     owner = "ShadowBlip";
     repo = "InputPlumber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dEw7i8riihqUWiB46ywa33m+BI2wSX8Ornl+6nxru8Y=";
+    hash = "sha256-nkcvqoexmw6ax3pLJJVDB0lhNbg9OVuqKahOJy0Y+PU=";
   };
 
-  cargoHash = "sha256-N2LTTqux78FainGZ+02ZDKNWNpIXmyv55TMhnTU7iPM=";
+  cargoHash = "sha256-K9JF6ZhLFxeZBYu8KMjeNp75/UL74FDQVSyfrjrjty0=";
 
   nativeBuildInputs = [
     pkg-config
