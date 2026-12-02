From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.fcitx5-qt: 5.1.16 -> 5.1.17
Date: Wed, 02 Dec 2026 00:49:38 +0000
Message-ID: <596360.patch.bb5e5d9c44e7@nixpkgs.nixlore.dev>
In-Reply-To: <596360@nixpkgs.nixlore.dev>
References: <596360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596360/commits/bb5e5d9c44e729286ebd25bef0312e952c40198a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
index 3c831df2e2ba..2c0ca4094197 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-qt${majorVersion}";
-  version = "5.1.16";
+  version = "5.1.17";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "fcitx5-qt";
     tag = finalAttrs.version;
-    hash = "sha256-UJxO+1F9fj6dZKyex680W1fHh+azoQGQAsLPSEQ8dHI=";
+    hash = "sha256-BmOVXu1JJtCUTtP+l7k+CYUcPk0HhVLjhjtB8YeAreo=";
   };
 
   postPatch = ''
