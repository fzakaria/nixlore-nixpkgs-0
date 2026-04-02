From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siomon: 0.2.2 -> 0.2.3
Date: Thu, 02 Apr 2026 08:09:10 +0000
Message-ID: <505942.patch.e594d3b6dc6f@nixpkgs.nixlore.dev>
In-Reply-To: <505942@nixpkgs.nixlore.dev>
References: <505942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505942/commits/e594d3b6dc6f241442cbdc954dd4290bf09c5dc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siomon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/siomon/package.nix b/pkgs/by-name/si/siomon/package.nix
index b63657b84b40..612f48bd16f8 100644
--- a/pkgs/by-name/si/siomon/package.nix
+++ b/pkgs/by-name/si/siomon/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "siomon";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "level1techs";
     repo = "siomon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ox4J2YKTN2Hf51+gyl6TKiS/6HIMbgplwv73tVAHFd0=";
+    hash = "sha256-XpVlfSIN7O0V2AeH8eeHg/jkLSCW+pWEHqo/xa7XWW0=";
   };
 
-  cargoHash = "sha256-PC8G/FQjIwdyUBtG6DBon/4ZseihrBUZ/L65Agh6hhY=";
+  cargoHash = "sha256-dUAuoIOW3pQKvb4LbJTss4RWLwHNrGefNzrV+eMjcO4=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
