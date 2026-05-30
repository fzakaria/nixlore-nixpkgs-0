From: "Nicholas Malcolm" <bubylou@pm.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_vintagestory:_1.22.2_=E2=86=92_1.22.3?=
Date: Sat, 30 May 2026 14:05:02 +0000
Message-ID: <525965.patch.0f1a265decf3@nixpkgs.nixlore.dev>
In-Reply-To: <525965@nixpkgs.nixlore.dev>
References: <525965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525965/commits/0f1a265decf3caa2d6399fede7432d2a6d286f19
X-GitHub-Login: bubylou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 8e6a339d2079..6506abe69ead 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -27,11 +27,11 @@ assert waylandSupport -> libxkbcommon != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vintagestory";
-  version = "1.22.2";
+  version = "1.22.3";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${finalAttrs.version}.tar.gz";
-    hash = "sha256-caLSOm/WXpXrjC1az72Nc0XDWOpWB2R9iVq8ShDEZgU=";
+    hash = "sha256-sa4Pj1DwT6W6LJCAYznmbyqPtMUTaLSNTkXS1imQp04=";
   };
 
   __structuredAttrs = true;
