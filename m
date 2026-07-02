From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagios: 4.5.11 -> 4.5.13
Date: Thu, 02 Jul 2026 20:45:52 +0000
Message-ID: <537932.patch.954fbf1114da@nixpkgs.nixlore.dev>
In-Reply-To: <537932@nixpkgs.nixlore.dev>
References: <537932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537932/commits/954fbf1114da6f7d5de892e8dea01c65cbe9cf58
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NagiosEnterprises/nagioscore/compare/nagios-4.5.11...nagios-4.5.13

Changelog: https://github.com/NagiosEnterprises/nagioscore/blob/nagios-4.5.13/Changelog
---
 pkgs/by-name/na/nagios/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nagios/package.nix b/pkgs/by-name/na/nagios/package.nix
index f453e98744a3..2b4b5fc0f3c4 100644
--- a/pkgs/by-name/na/nagios/package.nix
+++ b/pkgs/by-name/na/nagios/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nagios";
-  version = "4.5.11";
+  version = "4.5.13";
 
   src = fetchFromGitHub {
     owner = "NagiosEnterprises";
     repo = "nagioscore";
     tag = "nagios-${finalAttrs.version}";
-    hash = "sha256-RUiEVCOqEo0+oD6GPl9U3Y4C2Fz4uOGgSaBC+WIkxjs=";
+    hash = "sha256-6d49LhnerArXM2tTjyEe0/PU/THqxxptaSaBCKJzkiU=";
   };
 
   patches = [ ./nagios.patch ];
