From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboldcpp-cuda: 1.124 -> 1.124.2
Date: Sat, 14 Nov 2026 06:46:28 +0000
Message-ID: <587987.patch.2cea21c1c5c8@nixpkgs.nixlore.dev>
In-Reply-To: <587987@nixpkgs.nixlore.dev>
References: <587987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587987/commits/2cea21c1c5c8de4244d410dd02b937fa78e39626
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index bc6437f220c8..86e64d8fd773 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -186,13 +186,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.124";
+  version = "1.124.2";
 
   src = fetchFromGitHub {
     owner = "LostRuins";
     repo = "koboldcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fkr+932D9nehpikiFi04lgiAqbyllnx0qKmieazzJHw=";
+    hash = "sha256-eV2mIokX3Fc7zBUG5ucaFcjOTDvT6vI4Da7A8pqp3GM=";
   };
 
   __structuredAttrs = true;
