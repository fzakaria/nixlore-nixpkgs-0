From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-desktop: 2.0.0-unstable-2026-08-31 -> 2.1.0-pre1-unstable-2026-11-07
Date: Fri, 30 Oct 2026 09:50:37 +0000
Message-ID: <580900.patch.c5f368802022@nixpkgs.nixlore.dev>
In-Reply-To: <580900@nixpkgs.nixlore.dev>
References: <580900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580900/commits/c5f36880202223263596c7851916b4d8f09bd487
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index 4ae18297916b..23e01c8d0ddc 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "jellyfin-desktop";
-  version = "2.0.0-unstable-2026-08-31";
+  version = "2.1.0-pre1-unstable-2026-11-07";
 
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-desktop";
-    rev = "2cb4a4456fd29b5b62d825ef0e5df93ed6913328";
-    hash = "sha256-EbDTw7Nzq6JTF3YmIBNizDiPJ8wbc1leREfgCbME3Js=";
+    rev = "3fa72e5df57ab52c907b65bb42f2a05b7ae25cd6";
+    hash = "sha256-vxWqt9Xa/cggdfZMqzHhbQ0TTXfKaZ6jlHx8Lcg2rQQ=";
     fetchSubmodules = true;
   };
   patches = [
