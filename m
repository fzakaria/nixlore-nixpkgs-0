From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] license_finder: remove version from bundlerEnv
Date: Thu, 12 Feb 2026 09:27:42 +0000
Message-ID: <489734.patch.849f9faa4f6a@nixpkgs.nixlore.dev>
In-Reply-To: <489734@nixpkgs.nixlore.dev>
References: <489734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489734/commits/849f9faa4f6a44416fc6c4c042bd73bedb8ef4a3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/license_finder/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/license_finder/default.nix b/pkgs/development/tools/license_finder/default.nix
index 6eb7fe397a9c..2b3247c504df 100644
--- a/pkgs/development/tools/license_finder/default.nix
+++ b/pkgs/development/tools/license_finder/default.nix
@@ -7,7 +7,6 @@
 
 bundlerEnv {
   pname = "license_finder";
-  version = "7.0.1";
 
   inherit ruby;
   gemdir = ./.;
