From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.11 -> 2.2.17
Date: Sat, 31 Oct 2026 19:39:31 +0000
Message-ID: <581509.patch.123dd09a63ee@nixpkgs.nixlore.dev>
In-Reply-To: <581509@nixpkgs.nixlore.dev>
References: <581509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581509/commits/123dd09a63eeb5fd4c4c63ee7efc387f2dcc93be
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 0debc19137e3..312abd1c8a2f 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.11";
+  version = "2.2.17";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-jF11M5hfe48+Q9iO3h0NpKTow5p03D0Y3rfgC4jxEQ0=";
+      hash = "sha256-MDXyeCTtLuoltVB99iX+PIgNfECYmjV3oEBQ7kotOK0=";
     };
 
   patches = [
