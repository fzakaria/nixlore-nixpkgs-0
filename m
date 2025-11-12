From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parabolic: 2025.9.0 -> 2025.10.3
Date: Wed, 12 Nov 2025 18:32:02 +0000
Message-ID: <461002.patch.5fee05ab17c4@nixpkgs.nixlore.dev>
In-Reply-To: <461002@nixpkgs.nixlore.dev>
References: <461002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461002/commits/5fee05ab17c4735a36e272d4661e9d32f4077546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parabolic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
index e1d979b44321..9a24737aeee0 100644
--- a/pkgs/by-name/pa/parabolic/package.nix
+++ b/pkgs/by-name/pa/parabolic/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parabolic";
-  version = "2025.9.0";
+  version = "2025.10.3";
 
   src = fetchFromGitHub {
     owner = "NickvisionApps";
     repo = "Parabolic";
     tag = finalAttrs.version;
-    hash = "sha256-19lsgoAKk9mjTrEcbQ8GjSzGEep0zUxW8unn7euNS6w=";
+    hash = "sha256-DaycJ7eiYEPNOIbRL3kNfyxxup8B2EKIjIiJN9wPKCw=";
   };
 
   # Patches desktop file/dbus service bypassing wrapped executable
