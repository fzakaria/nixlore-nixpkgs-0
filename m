From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pattypan: 22.03 -> 26.02
Date: Fri, 27 Feb 2026 18:27:33 +0000
Message-ID: <494901.patch.795d69beac88@nixpkgs.nixlore.dev>
In-Reply-To: <494901@nixpkgs.nixlore.dev>
References: <494901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494901/commits/795d69beac880fc7e0850ef32e3ce34f2b456fd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pattypan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pattypan/package.nix b/pkgs/by-name/pa/pattypan/package.nix
index 62c2fba5494c..fb9e308e9e99 100644
--- a/pkgs/by-name/pa/pattypan/package.nix
+++ b/pkgs/by-name/pa/pattypan/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pattypan";
-  version = "22.03";
+  version = "26.02";
 
   src = fetchFromGitHub {
     owner = "yarl";
     repo = "pattypan";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wMQrBg+rEV1W7NgtWFXZr3pAxpyqdbEBKLNwDDGju2I=";
+    hash = "sha256-d4OF2ayL56R6j2js44e3tOUY5kNqWSM2L4VQw0f6OoY=";
   };
 
   nativeBuildInputs = [
