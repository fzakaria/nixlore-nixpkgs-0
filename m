From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rumdl: modernise
Date: Sun, 12 Jul 2026 14:58:22 +0000
Message-ID: <541068.patch.879f9ce3d2e2@nixpkgs.nixlore.dev>
In-Reply-To: <541068@nixpkgs.nixlore.dev>
References: <541068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541068/commits/879f9ce3d2e2ffa183744acd1f3e0c839078da65
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumdl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index dec1e4b6f456..60239541b301 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
   version = "0.2.31";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "rvben";
     repo = "rumdl";
