From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-desktop: 2.1.0-pre1-unstable-2026-11-07 -> 2.1.0-pre2-unstable-2026-11-30
Date: Mon, 23 Nov 2026 08:52:40 +0000
Message-ID: <592024.patch.992e250dcae3@nixpkgs.nixlore.dev>
In-Reply-To: <592024@nixpkgs.nixlore.dev>
References: <592024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592024/commits/992e250dcae30c6b7e0f446dca5779a6e4f6d7d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index 23e01c8d0ddc..0a382b2a2e85 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "jellyfin-desktop";
-  version = "2.1.0-pre1-unstable-2026-11-07";
+  version = "2.1.0-pre2-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-desktop";
-    rev = "3fa72e5df57ab52c907b65bb42f2a05b7ae25cd6";
-    hash = "sha256-vxWqt9Xa/cggdfZMqzHhbQ0TTXfKaZ6jlHx8Lcg2rQQ=";
+    rev = "17a02b7ae1a8ff87c9bef00ab796c517a975bc09";
+    hash = "sha256-vr/GPn78eDSGoEvXvGdODYSOws9clbkmgIGF7HIf+zA=";
     fetchSubmodules = true;
   };
   patches = [
