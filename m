From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katawa-shoujo-re-engineered: 2.0.5-unstable-2026-11-28 -> 2.0.5
Date: Mon, 30 Nov 2026 18:01:59 +0000
Message-ID: <595693.patch.7e086bf6f696@nixpkgs.nixlore.dev>
In-Reply-To: <595693@nixpkgs.nixlore.dev>
References: <595693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595693/commits/7e086bf6f696e5072431f52e652d32c21c358fd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
index 141bc2ce3c81..e56ac106b2ae 100644
--- a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
+++ b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
@@ -11,7 +11,7 @@
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "katawa-shoujo-re-engineered";
   # Use unstable to fix https://codeberg.org/fhs/katawa-shoujo-re-engineered/issues/238
-  version = "2.0.5-unstable-2026-11-28";
+  version = "2.0.5";
 
   src = fetchFromCodeberg {
     # GitHub mirror at fleetingheart/ksre
