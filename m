From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/42] kea: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:21 +0000
Message-ID: <581583.patch.f5737f200731@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/f5737f2007311190e703a55fe94da74832073a9d
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kea/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index 86f43eb04795..2af1afb42ce8 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -124,8 +124,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    # error: in-class initializer for static data member is not a constant expression
-    broken = stdenv.hostPlatform.isDarwin;
     changelog = "https://gitlab.isc.org/isc-projects/kea/-/wikis/Release-Notes/release-notes-${finalAttrs.version}";
     homepage = "https://kea.isc.org/";
     description = "High-performance, extensible DHCP server by ISC";
