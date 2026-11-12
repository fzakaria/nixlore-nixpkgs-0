From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlto: enable structuredAttrs
Date: Thu, 12 Nov 2026 17:54:10 +0000
Message-ID: <587282.patch.d2f48e14feed@nixpkgs.nixlore.dev>
In-Reply-To: <587282@nixpkgs.nixlore.dev>
References: <587282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587282/commits/d2f48e14feeda99dc721f3271cf986b2dc6d4ef2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlto/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xm/xmlto/package.nix b/pkgs/by-name/xm/xmlto/package.nix
index 5afdd332b3cf..7e49fd56836b 100644
--- a/pkgs/by-name/xm/xmlto/package.nix
+++ b/pkgs/by-name/xm/xmlto/package.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
     package = finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://pagure.io/xmlto/blob/master/f/ChangeLog";
     description = "Front-end to an XSL toolchain";
