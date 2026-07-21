From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtklib-ex: 2.5.1 -> 2.5.1_pre
Date: Tue, 21 Jul 2026 18:52:24 +0000
Message-ID: <544309.patch.30401c1c0b0e@nixpkgs.nixlore.dev>
In-Reply-To: <544309@nixpkgs.nixlore.dev>
References: <544309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544309/commits/30401c1c0b0e3632bfdf15546d6cc65f4680d2df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtklib-ex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtklib-ex/package.nix b/pkgs/by-name/rt/rtklib-ex/package.nix
index c8e9a04f9696..636951f6caac 100644
--- a/pkgs/by-name/rt/rtklib-ex/package.nix
+++ b/pkgs/by-name/rt/rtklib-ex/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtklib-ex";
-  version = "2.5.1";
+  version = "2.5.1_pre";
 
   src = fetchFromGitHub {
     owner = "rtklibexplorer";
     repo = "RTKLIB";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IGjrLuw3q0J6NXv2+Y3N22+nBu31W63QkmZpuHuvQnc=";
+    hash = "sha256-ZOfZfUxvpkum1ibn7C3cvK9dQxX8P3Ny+cxS4jj5Fkk=";
   };
 
   nativeBuildInputs = [
