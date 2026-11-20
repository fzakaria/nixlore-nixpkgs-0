From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libsignal-ffi: add logn to maintainers
Date: Fri, 20 Nov 2026 15:17:58 +0000
Message-ID: <590888.patch.759606579832@nixpkgs.nixlore.dev>
In-Reply-To: <590888@nixpkgs.nixlore.dev>
References: <590888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590888/commits/75960657983254260357824c4b2ae67f860015a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c5206f842ec4a8c37e595e5c67faecdc4a43572e)
---
 pkgs/by-name/li/libsignal-ffi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libsignal-ffi/package.nix b/pkgs/by-name/li/libsignal-ffi/package.nix
index 9b4065aeee42..bafd05165f4e 100644
--- a/pkgs/by-name/li/libsignal-ffi/package.nix
+++ b/pkgs/by-name/li/libsignal-ffi/package.nix
@@ -65,6 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       pentane
       SchweGELBin
+      logn
     ];
   };
 })
