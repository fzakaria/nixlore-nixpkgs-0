From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbspy: 0.55.0 -> 0.56.0
Date: Sun, 22 Nov 2026 08:28:27 +0000
Message-ID: <591639.patch.fc075e311fb6@nixpkgs.nixlore.dev>
In-Reply-To: <591639@nixpkgs.nixlore.dev>
References: <591639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591639/commits/fc075e311fb6ba2491b1c1c752283345f4e13a92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbspy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rb/rbspy/package.nix b/pkgs/by-name/rb/rbspy/package.nix
index c0696084221b..c48b485682cd 100644
--- a/pkgs/by-name/rb/rbspy/package.nix
+++ b/pkgs/by-name/rb/rbspy/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rbspy";
-  version = "0.55.0";
+  version = "0.56.0";
 
   src = fetchFromGitHub {
     owner = "rbspy";
     repo = "rbspy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RedYnOggCA0ET9K204XE4TVAB/bb9sqDg0uKFp8kswk=";
+    hash = "sha256-B2r6FNp7zKmAwHIQDz22ZdJve0nrhcqifECcRrZnHzM=";
   };
 
-  cargoHash = "sha256-9vjL+8fHOwD5dyV8OpBHn1xrn+oEy49bS89kd3Nj8OY=";
+  cargoHash = "sha256-iDDmsv3J0D3+O401rFnBB53KjM/I+MQ8LAM7P2OmjcI=";
 
   doCheck = true;
 
