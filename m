From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolibarr: add CVE-2026-23500 to knownVulnerabilities
Date: Sun, 19 Apr 2026 17:08:20 +0000
Message-ID: <511496.patch.bccadb835860@nixpkgs.nixlore.dev>
In-Reply-To: <511496@nixpkgs.nixlore.dev>
References: <511496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511496/commits/bccadb835860c8e314631687e3631b19861b807f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/511423
---
 pkgs/by-name/do/dolibarr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index 7e4ea723993c..ce8e8b8d67c2 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
     knownVulnerabilities = [
       # https://github.com/NixOS/nixpkgs/issues/505605
       "CVE-2026-34036"
+
+      # https://github.com/NixOS/nixpkgs/issues/511423
+      "CVE-2026-23500"
     ];
   };
 })
