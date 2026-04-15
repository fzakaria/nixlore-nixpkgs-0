From: "Garrett Gonzalez-Rivas" <emailforggr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] set `strictDeps` and `__structuredAttrs` to true
Date: Wed, 15 Apr 2026 10:18:51 +0000
Message-ID: <510248.patch.347ed28c8ed7@nixpkgs.nixlore.dev>
In-Reply-To: <510248@nixpkgs.nixlore.dev>
References: <510248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510248/commits/347ed28c8ed7649fd91748b5895f804041474bf5
X-GitHub-Login: GarrettGR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logitune/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lo/logitune/package.nix b/pkgs/by-name/lo/logitune/package.nix
index 0a76f2f4edef..645667da5616 100644
--- a/pkgs/by-name/lo/logitune/package.nix
+++ b/pkgs/by-name/lo/logitune/package.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_TESTING=OFF"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Configure Logitech devices on Linux (Options+ clone)";
     homepage = "https://github.com/mmaher88/logitune";
