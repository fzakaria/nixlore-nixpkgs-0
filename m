From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apl387: 2026-10-30 -> 2026-11-24
Date: Tue, 24 Nov 2026 01:46:39 +0000
Message-ID: <592375.patch.d2bfde79a832@nixpkgs.nixlore.dev>
In-Reply-To: <592375@nixpkgs.nixlore.dev>
References: <592375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592375/commits/d2bfde79a8321b2dab0ba1cf599c82390e8e22d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apl387/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apl387/package.nix b/pkgs/by-name/ap/apl387/package.nix
index 0403a28b882f..cf68669874c4 100644
--- a/pkgs/by-name/ap/apl387/package.nix
+++ b/pkgs/by-name/ap/apl387/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "apl387";
-  version = "2026-10-30";
+  version = "2026-11-24";
 
   src = fetchFromGitHub {
     owner = "dyalog";
     repo = "APL387";
     tag = finalAttrs.version;
-    hash = "sha256-UdKSmbZoGAy8g9FfVGz8/n+2BY9tBSulcpkWRqLZ+eg=";
+    hash = "sha256-IHxkt/plfdKm2PO60kRpxbtKbgkewOMYCumT993alwk=";
   };
 
   nativeBuildInputs = [
