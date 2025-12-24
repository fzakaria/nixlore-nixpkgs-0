From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kitsas: add changelog meta attribute
Date: Wed, 24 Dec 2025 12:08:25 +0000
Message-ID: <473836.patch.b3d3c272a119@nixpkgs.nixlore.dev>
In-Reply-To: <473836@nixpkgs.nixlore.dev>
References: <473836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473836/commits/b3d3c272a119499c389138416c80ad325eac5b26
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitsas/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
index 5c78377fdd3a..be9988d60a45 100644
--- a/pkgs/by-name/ki/kitsas/package.nix
+++ b/pkgs/by-name/ki/kitsas/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   meta = {
+    changelog = "https://github.com/artoh/kitupiikki/releases/tag/v.${finalAttrs.version}";
     description = "Accounting tool suitable for Finnish associations and small business";
     homepage = "https://github.com/artoh/kitupiikki";
     license = lib.licenses.gpl3Plus;
