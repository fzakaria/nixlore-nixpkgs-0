From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samrewritten: 1.6.1 -> 1.6.5
Date: Sat, 31 Oct 2026 04:37:37 +0000
Message-ID: <581269.patch.93f193343e25@nixpkgs.nixlore.dev>
In-Reply-To: <581269@nixpkgs.nixlore.dev>
References: <581269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581269/commits/93f193343e256c53df2ae66b6af1d109a78f935d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samrewritten/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
index 9b229261e1d4..d180c9604532 100644
--- a/pkgs/by-name/sa/samrewritten/package.nix
+++ b/pkgs/by-name/sa/samrewritten/package.nix
@@ -15,16 +15,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "samrewritten";
-  version = "1.6.1";
+  version = "1.6.5";
 
   src = fetchFromGitHub {
     owner = "PaulCombal";
     repo = "SamRewritten";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LSKbBH40TZTD3XYCb81zUYk2rqZg8tmcb/lDrKj5ans=";
+    hash = "sha256-DtcvAaON2qfeexj2lJaRFx1bromXoS9a9XbyKND98y0=";
   };
 
-  cargoHash = "sha256-YZ2xNLUEuoUOmrL8yP0ug/1wk8N7VG91cdyLqADrfVg=";
+  cargoHash = "sha256-D8wefWRSbWoohDqB8CdugdLxDGlY+uccS+j+c/9jkjw=";
 
   # Tests require network access and a running Steam client. Skipping.
   doCheck = false;
