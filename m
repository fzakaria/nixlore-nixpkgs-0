From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/90] libapparmor: enable structuredAttrs
Date: Sat, 07 Nov 2026 22:41:01 +0000
Message-ID: <584726.patch.1730bee11c3d@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/1730bee11c3dab84e5c390e422af34f375667b8f
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libapparmor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
index 6b51edcba633..0b7db8ec1daf 100644
--- a/pkgs/by-name/li/libapparmor/package.nix
+++ b/pkgs/by-name/li/libapparmor/package.nix
@@ -98,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
     apparmorRulesFromClosure = callPackage ./apparmorRulesFromClosure.nix { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://apparmor.net/";
     description = "Mandatory access control system - core library";
