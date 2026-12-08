From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comrak: 1.2.0 -> 1.3.0
Date: Tue, 08 Dec 2026 16:56:00 +0000
Message-ID: <599488.patch.cc7fd4f04718@nixpkgs.nixlore.dev>
In-Reply-To: <599488@nixpkgs.nixlore.dev>
References: <599488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599488/commits/cc7fd4f04718ce5146e57d1c7e780cf2808c9a7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comrak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comrak/package.nix b/pkgs/by-name/co/comrak/package.nix
index d10dd303cef1..c4e391f80c28 100644
--- a/pkgs/by-name/co/comrak/package.nix
+++ b/pkgs/by-name/co/comrak/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "comrak";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "kivikakk";
     repo = "comrak";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-xDzQu1sTJeYrqtXGf8MPi5Nz8AlYfGAsaXRVVaN76xU=";
+    sha256 = "sha256-3jlHYjyAUNoUDBwL6x+AB8fD4HtfwPSt5DEU3mfcRnY=";
   };
 
-  cargoHash = "sha256-PvmYCT+o7839XkRazrFsdmFUe4HDhsPPPafTIu/wiEM=";
+  cargoHash = "sha256-rK8VP2yZPcQ9eMXUBXtgxQ4e8N+yKebiXZctfosyvII=";
 
   nativeBuildInputs = [ pkg-config ];
 
