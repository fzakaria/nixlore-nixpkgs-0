From: "Austin Butler" <austin@butler.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedrp: 3.30.0 -> 3.31.0
Date: Tue, 01 Sep 2026 06:24:23 +0000
Message-ID: <558695.patch.45257ee319f6@nixpkgs.nixlore.dev>
In-Reply-To: <558695@nixpkgs.nixlore.dev>
References: <558695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558695/commits/45257ee319f63ea3962b746b61d92a5132d51d46
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 14453b349c0f..5b6e9f78aa30 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -72,13 +72,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.30.0";
+  version = "3.31.0";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     tag = finalAttrs.version;
-    hash = "sha256-Fy7TB7cRHXB86deb86eg05Cwf9SHU0C/Qnfj5Ylmjug=";
+    hash = "sha256-WZXVX5d4d4zhrPTBomaLB4wEGxyn98yNgdgQrlVsnaQ=";
   };
 
   postPatch = ''
