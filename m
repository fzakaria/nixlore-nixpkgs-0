From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shira: 1.7.1-unstable-2025-08-31 -> 1.8.2
Date: Fri, 06 Mar 2026 04:40:38 +0000
Message-ID: <497087.patch.1131a4ffc84e@nixpkgs.nixlore.dev>
In-Reply-To: <497087@nixpkgs.nixlore.dev>
References: <497087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497087/commits/1131a4ffc84ea3e024877de51c26cadf3a955c04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shira/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
index 4fd7651f10de..bf814cb9e17a 100644
--- a/pkgs/by-name/sh/shira/package.nix
+++ b/pkgs/by-name/sh/shira/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "shira";
-  version = "1.7.1-unstable-2025-08-31";
+  version = "1.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
