From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: 0.5.28 -> 0.5.32
Date: Mon, 30 Nov 2026 04:22:23 +0000
Message-ID: <595372.patch.32063421910b@nixpkgs.nixlore.dev>
In-Reply-To: <595372@nixpkgs.nixlore.dev>
References: <595372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595372/commits/32063421910bae45edc3117bcf7272e074d94992
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 370bd2959726..6db78015bea2 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -52,16 +52,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rio";
-  version = "0.5.28";
+  version = "0.5.32";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sv9G2YGG4CEWbWlrUSBs1zdzMPZbGpvBYsOIxmTrxOg=";
+    hash = "sha256-E6GlbcvPyGV6M3J081TVb7yUBXkKK96maYDHiuBQl4M=";
   };
 
-  cargoHash = "sha256-ygX7saxVxK9NpnsO2J1zx7sWduTkhkD4RlB8SNLavGY=";
+  cargoHash = "sha256-fwiQJKHJJ4JHcWmXFgq5yFUoXmqjQGqxLZaM1eAw92A=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
