From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katawa-shoujo-re-engineered: 2.0.5-unstable-2026-11-28 -> 2.0.5
Date: Thu, 10 Dec 2026 21:48:32 +0000
Message-ID: <600513.patch.d546e2bb5954@nixpkgs.nixlore.dev>
In-Reply-To: <600513@nixpkgs.nixlore.dev>
References: <600513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600513/commits/d546e2bb5954cd35e01a6b02b17e838a7d90068c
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
