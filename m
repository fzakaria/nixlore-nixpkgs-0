From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inko: 0.20.0 -> 0.21.1
Date: Mon, 27 Jul 2026 05:42:18 +0000
Message-ID: <546184.patch.85c5d0e6652c@nixpkgs.nixlore.dev>
In-Reply-To: <546184@nixpkgs.nixlore.dev>
References: <546184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546184/commits/85c5d0e6652c6e08c21d5c1d399d4cf76be83f7e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inko/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inko/package.nix b/pkgs/by-name/in/inko/package.nix
index 4eec30faba04..0926cf00221d 100644
--- a/pkgs/by-name/in/inko/package.nix
+++ b/pkgs/by-name/in/inko/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inko";
-  version = "0.20.0";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "inko-lang";
     repo = "inko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bisw84MwdLb2pgzwQ5zpZiyNHSWtdJ2QpaFn40x+SdI=";
+    hash = "sha256-UbIBifuAMSeTwUYaD8l/kN1jd9nIQLp1Z7gf7/92G4o=";
   };
 
-  cargoHash = "sha256-+3U3rMVF3qwyTIGOb/6NIxSBdiLuf/uY/VL3tYHte+c=";
+  cargoHash = "sha256-5mtmwr3Cfn/nOpZyEfwONkcxBqMArQT23AhS04iS6LA=";
 
   buildInputs = [
     libffi
