From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.6 -> 2.2.11
Date: Fri, 23 Oct 2026 05:02:50 +0000
Message-ID: <577665.patch.7899395cae13@nixpkgs.nixlore.dev>
In-Reply-To: <577665@nixpkgs.nixlore.dev>
References: <577665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577665/commits/7899395cae13c83790406d371e563a8677db70ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 627dba3085db..0debc19137e3 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.6";
+  version = "2.2.11";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-LeEEuGvgvWS9x0VSXuN5xnR+NQrFcmibSfJRwZ9qqDs=";
+      hash = "sha256-jF11M5hfe48+Q9iO3h0NpKTow5p03D0Y3rfgC4jxEQ0=";
     };
 
   patches = [
