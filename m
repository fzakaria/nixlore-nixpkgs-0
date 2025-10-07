From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-mpv-shim: 1.11.0-unstable-2025-03-17 -> 1.11.0
Date: Tue, 07 Oct 2025 11:44:04 +0000
Message-ID: <449479.patch.b4abebfa3cbc@nixpkgs.nixlore.dev>
In-Reply-To: <449479@nixpkgs.nixlore.dev>
References: <449479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449479/commits/b4abebfa3cbcb0ba9adc7d9cb9a74ab12ec67d0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/plex-mpv-shim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
index 9d0b91b6fd02..9029c75ba3ca 100644
--- a/pkgs/applications/video/plex-mpv-shim/default.nix
+++ b/pkgs/applications/video/plex-mpv-shim/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonApplication {
   pname = "plex-mpv-shim";
-  version = "1.11.0-unstable-2025-03-17";
+  version = "1.11.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
