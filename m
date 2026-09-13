From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/39] localsend: remove redundant strictDeps
Date: Sun, 13 Sep 2026 16:10:55 +0000
Message-ID: <562933.patch.8b9d9568613d@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/8b9d9568613d5e4cc95be7710a1111b358ad108b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/linux.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index 5af1a024f2ed..bc2831db0ccf 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -26,8 +26,6 @@
 flutter341.buildFlutterApplication (finalAttrs: {
   inherit pname version;
 
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "localsend";
     repo = "localsend";
