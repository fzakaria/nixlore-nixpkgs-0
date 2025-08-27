From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] dolibarr: mark as insecure
Date: Wed, 27 Aug 2025 08:49:37 +0000
Message-ID: <437452.patch.33408fa0b397@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/33408fa0b3971d907300318cbd574bd5f0386354
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolibarr/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index 9dfba98b1fb9..7e4ea723993c 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -46,5 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://dolibarr.org/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ GaetanLepage ];
+    knownVulnerabilities = [
+      # https://github.com/NixOS/nixpkgs/issues/505605
+      "CVE-2026-34036"
+    ];
   };
 })
