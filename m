From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gflanguages: 0.7.11 -> 0.7.12
Date: Sun, 22 Nov 2026 08:50:52 +0000
Message-ID: <591647.patch.5cd1d9f0b988@nixpkgs.nixlore.dev>
In-Reply-To: <591647@nixpkgs.nixlore.dev>
References: <591647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591647/commits/5cd1d9f0b988ace2097fc07105156c0dedb8873f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gflanguages/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gflanguages/default.nix b/pkgs/development/python-modules/gflanguages/default.nix
index a5f86b4840cc..891e72e94827 100644
--- a/pkgs/development/python-modules/gflanguages/default.nix
+++ b/pkgs/development/python-modules/gflanguages/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gflanguages";
-  version = "0.7.11";
+  version = "0.7.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "lang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-skybvMeSP+F3Bz3PJEB7ZIEVhLdwBc8+VemDcC+1FZc=";
+    hash = "sha256-vXLe/KkWe4CMepYkOKMiE4H3PGV3ocgn/66Ul2Qw4fE=";
   };
 
   # Relax the dependency on protobuf 3. Other packages in the Google Fonts
