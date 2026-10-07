From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libglibutil: 1.0.82 -> 1.0.83
Date: Wed, 07 Oct 2026 01:42:32 +0000
Message-ID: <571143.patch.f4def79d61a7@nixpkgs.nixlore.dev>
In-Reply-To: <571143@nixpkgs.nixlore.dev>
References: <571143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571143/commits/f4def79d61a7f78a8bbf3a8463b9736d714689ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libglibutil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libglibutil/package.nix b/pkgs/by-name/li/libglibutil/package.nix
index ac7b4c4f6561..fbbeb624d5d4 100644
--- a/pkgs/by-name/li/libglibutil/package.nix
+++ b/pkgs/by-name/li/libglibutil/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libglibutil";
-  version = "1.0.82";
+  version = "1.0.83";
 
   src = fetchFromGitHub {
     owner = "sailfishos";
     repo = "libglibutil";
     rev = finalAttrs.version;
-    sha256 = "sha256-etFvEqU3WeXkImRhXgEw0Pd2gZvuQK4Sy4pIIyuazqc=";
+    sha256 = "sha256-pdS44uDYhxE++qH/1fkGYOZlHXPEgjgU6Hcr40luD0U=";
   };
 
   outputs = [
