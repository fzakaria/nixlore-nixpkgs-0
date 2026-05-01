From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision{,-unwrapped}: mark as broken, remove pandapip1 and add coolGi as maintainer
Date: Fri, 01 May 2026 23:53:31 +0000
Message-ID: <515666.patch.3b2802441fc7@nixpkgs.nixlore.dev>
In-Reply-To: <515666@nixpkgs.nixlore.dev>
References: <515666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515666/commits/3b2802441fc789bc664e5171ff31c902070a4bb5
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
index 8f77829a7ea9..a52e647349d6 100644
--- a/pkgs/by-name/en/envision-unwrapped/package.nix
+++ b/pkgs/by-name/en/envision-unwrapped/package.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    broken = true;
     description = "UI for building, configuring and running Monado, the open source OpenXR runtime";
     homepage = "https://gitlab.com/gabmus/envision";
     license = lib.licenses.agpl3Only;
@@ -110,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     # envision (wrapped) requires frequent updates to the dependency list;
     # the more people that can help with this, the better.
     maintainers = with lib.maintainers; [
-      pandapip1
+      coolGi
       Scrumplex
       txkyel
     ];
