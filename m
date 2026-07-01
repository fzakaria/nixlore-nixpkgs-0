From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seclists: 2025.3 -> 2026.1
Date: Wed, 01 Jul 2026 21:39:16 +0000
Message-ID: <537584.patch.2e9154879daf@nixpkgs.nixlore.dev>
In-Reply-To: <537584@nixpkgs.nixlore.dev>
References: <537584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537584/commits/2e9154879dafd127bc456b99f373597e68789967
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielmiessler/SecLists/compare/2025.3...2025.3
---
 pkgs/by-name/se/seclists/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/seclists/package.nix b/pkgs/by-name/se/seclists/package.nix
index bc205ace8cc3..7038d21a93a1 100644
--- a/pkgs/by-name/se/seclists/package.nix
+++ b/pkgs/by-name/se/seclists/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "seclists";
-  version = "2025.3";
+  version = "2026.1";
 
   src = fetchFromGitHub {
     owner = "danielmiessler";
