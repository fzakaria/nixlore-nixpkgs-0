From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] konbucase: 4.5.1 -> 5.0.0
Date: Thu, 15 Oct 2026 04:46:27 +0000
Message-ID: <574247.patch.05bcdc48e84c@nixpkgs.nixlore.dev>
In-Reply-To: <574247@nixpkgs.nixlore.dev>
References: <574247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574247/commits/05bcdc48e84c69b123a484cd7f4866cd95fdd970
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/konbucase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/konbucase/package.nix b/pkgs/by-name/ko/konbucase/package.nix
index 9097e6a19543..9814adf2e826 100644
--- a/pkgs/by-name/ko/konbucase/package.nix
+++ b/pkgs/by-name/ko/konbucase/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "konbucase";
-  version = "4.5.1";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "ryonakano";
     repo = "konbucase";
     tag = finalAttrs.version;
-    hash = "sha256-MD+hWZ2+gDuaXdqPUMwbROEzvUgq/YcxGjbz+1fkI9M=";
+    hash = "sha256-ItFyA2a4ju+hi/76mZ6oaKWsSHV0cChr5E1oKMN1+KE=";
     fetchSubmodules = true;
   };
 
