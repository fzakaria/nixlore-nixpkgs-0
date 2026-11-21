From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] warpgate: 0.30.4 -> 0.30.6
Date: Sat, 21 Nov 2026 12:11:06 +0000
Message-ID: <591258.patch.4917e5695801@nixpkgs.nixlore.dev>
In-Reply-To: <591258@nixpkgs.nixlore.dev>
References: <591258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591258/commits/4917e5695801ca32700b079ff9ee4a839534b766
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warpgate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index 90364802f324..80e8d33bb325 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -44,16 +44,16 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "warpgate";
-    version = "0.30.4";
+    version = "0.30.6";
 
     src = fetchFromGitHub {
       owner = "warp-tech";
       repo = "warpgate";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-pj2nGp/7QK7es45RKhJAFBdyUQFS/8C58Kag5n7wHNg=";
+      hash = "sha256-XZr/Ikqhr7j27aJlIWp6J7PWxHb9MuIPM/KzoudI51g=";
     };
 
-    cargoHash = "sha256-zq3HwcJZ6PiC716Qdc0aq+yu5XfV09dPXlt415v0xI8=";
+    cargoHash = "sha256-ok5cIjoVlUEm0aMvFoiXaFFkegtlQfOusgQxyEv0R5E=";
 
     patches = [
       (replaceVars ./hardcode-version.patch { inherit (finalAttrs) version; })
