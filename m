From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtklib-ex: 2.5.1 -> 2.5.1_pre
Date: Sun, 27 Sep 2026 14:05:19 +0000
Message-ID: <567510.patch.0674b33cf8e5@nixpkgs.nixlore.dev>
In-Reply-To: <567510@nixpkgs.nixlore.dev>
References: <567510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567510/commits/0674b33cf8e542df5bd28dca63c5138c07440220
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
