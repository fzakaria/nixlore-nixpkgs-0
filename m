From: "Oliver Davies" <opdavies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sculpin4: 4.0.0-alpha3 -> 4.0.0-alpha4
Date: Mon, 07 Sep 2026 11:10:32 +0000
Message-ID: <560840.patch.eee57f789170@nixpkgs.nixlore.dev>
In-Reply-To: <560840@nixpkgs.nixlore.dev>
References: <560840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560840/commits/eee57f7891704352a02ee914c50e47b569004602
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sculpin4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sculpin4/package.nix b/pkgs/by-name/sc/sculpin4/package.nix
index 9a60aa37e603..99c56887284e 100644
--- a/pkgs/by-name/sc/sculpin4/package.nix
+++ b/pkgs/by-name/sc/sculpin4/package.nix
@@ -9,18 +9,18 @@ php.buildComposerProject2 rec {
   __structuredAttrs = true;
 
   pname = "sculpin4";
-  version = "4.0.0-alpha3";
+  version = "4.0.0-alpha4";
 
   src = fetchFromGitHub {
     owner = "sculpin";
     repo = "sculpin";
     tag = version;
-    hash = "sha256-4qydUKqi5sPrYKXScND7XwdFItLlud8/VvMla4UOdm0=";
+    hash = "sha256-I6n9D2vTSLYKbtXV5XvGC4n0AAEmVyvJPTq62IFcUYg=";
   };
 
   php = php85;
 
-  vendorHash = "sha256-LO8UBz1+LWoLd13bjL26Mq0zsxzhaanhES/OrM419iA=";
+  vendorHash = "sha256-V+dL22TYv6YR17Lt/0Vq0V5HslEjTXTZMSh+aKx1tsY=";
 
   meta = {
     description = "PHP static site generator";
