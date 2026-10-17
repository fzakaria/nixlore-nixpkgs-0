From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easycrypt: 2026.09 -> 2026.10
Date: Sat, 17 Oct 2026 16:12:33 +0000
Message-ID: <575314.patch.c753d46007b4@nixpkgs.nixlore.dev>
In-Reply-To: <575314@nixpkgs.nixlore.dev>
References: <575314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575314/commits/c753d46007b4e7e563d11a32d03fe7e9fba3864c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/easycrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/easycrypt/default.nix b/pkgs/applications/science/logic/easycrypt/default.nix
index ea82adf13444..d3b5ce8912c5 100644
--- a/pkgs/applications/science/logic/easycrypt/default.nix
+++ b/pkgs/applications/science/logic/easycrypt/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "easycrypt";
-  version = "2026.09";
+  version = "2026.10";
 
   src = fetchFromGitHub {
     owner = "easycrypt";
     repo = "easycrypt";
     tag = "r${finalAttrs.version}";
-    hash = "sha256-7ZnGZOZyV5znDGzg0c3XSsliQyOFOwJp2iyAzJtDNwk=";
+    hash = "sha256-HOmuJPal5lc9yw/WIOSoIMf02mpwUAFT4Krgh2eXGg8=";
   };
 
   nativeBuildInputs =
