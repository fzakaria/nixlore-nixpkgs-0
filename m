From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coder: 2.38.11 -> 2.39.5
Date: Tue, 08 Dec 2026 17:51:37 +0000
Message-ID: <599505.patch.673c5a768219@nixpkgs.nixlore.dev>
In-Reply-To: <599505@nixpkgs.nixlore.dev>
References: <599505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599505/commits/673c5a76821905f739a09498b4c523f8e88af069
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coder/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
index 5b518de6df3d..8858c8cbe393 100644
--- a/pkgs/by-name/co/coder/package.nix
+++ b/pkgs/by-name/co/coder/package.nix
@@ -15,14 +15,6 @@ let
 
   channels = {
     stable = {
-      version = "2.38.11";
-      hash = {
-        x86_64-linux = "sha256-ZLcLT9GnJqx3squxcTlRrxpC0LNTimGZk+Zu236zxSw=";
-        aarch64-linux = "sha256-wyQ9NhMnDg331/8FaG8ASWqv2N6TRuoUU9GEmvmYHQY=";
-        aarch64-darwin = "sha256-PeayO3fgNDNh0Fv/miqFwxbtWaXRV2+Yjsr/GiTL7lA=";
-      };
-    };
-    mainline = {
       version = "2.39.5";
       hash = {
         x86_64-linux = "sha256-vied4H/SJbisl7ayNq+1GhCMnTISLNS5dXaZMPZUZVY=";
@@ -30,6 +22,14 @@ let
         aarch64-darwin = "sha256-mxT/f0UqsEneDjTTgmwwHbgVYRz0oc8Ho/hWVO1OIqI=";
       };
     };
+    mainline = {
+      version = "2.40.0";
+      hash = {
+        x86_64-linux = "sha256-nAbbSiImDss86mqs5JDsG/sakk1zwqC76OsIXWl68wo=";
+        aarch64-linux = "sha256-xAr6SD8oU82vz3OlodHUDwykNDpf/fI90UWu0KX1XOo=";
+        aarch64-darwin = "sha256-ehUGlejJuJ76SNvp9IMHYLkEfl1+NrYAowQnTS8yuQs=";
+      };
+    };
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
