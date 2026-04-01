From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-ice: 2025.12.08 -> 2026.03.26
Date: Wed, 01 Apr 2026 06:07:22 +0000
Message-ID: <505564.patch.8c6abde6af47@nixpkgs.nixlore.dev>
In-Reply-To: <505564@nixpkgs.nixlore.dev>
References: <505564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505564/commits/8c6abde6af472b6cc17ca72560a80ff19b27ebdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-ice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
index acc0594295b5..f8f0238da9e9 100644
--- a/pkgs/by-name/ri/rime-ice/package.nix
+++ b/pkgs/by-name/ri/rime-ice/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rime-ice";
-  version = "2025.12.08";
+  version = "2026.03.26";
 
   src = fetchFromGitHub {
     owner = "iDvel";
     repo = "rime-ice";
     tag = finalAttrs.version;
-    hash = "sha256-GyiOlTr1Nw2ANTE7/fdyrPQkvRFWOyal3oAcDvsqF5A=";
+    hash = "sha256-hRtA1cYAQm7M+dPSThedqKogr8YMkP9WQFEZw5pdCbU=";
   };
 
   installPhase = ''
