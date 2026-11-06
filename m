From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vaultwarden: use npmDepsFetcherVersion 2
Date: Fri, 06 Nov 2026 07:48:53 +0000
Message-ID: <583905.patch.9f82170df43c@nixpkgs.nixlore.dev>
In-Reply-To: <583905@nixpkgs.nixlore.dev>
References: <583905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583905/commits/9f82170df43c6e1bebba179e9c80dc83507fbe85
X-GitHub-Login: paolobarbolini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no version 3 yet, hashes will break in the future if we add a
new version.

(cherry picked from commit ac8a2ab1a8fd71babdee1368a82fae59bfc3aacc)
---
 pkgs/by-name/va/vaultwarden/webvault.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
index 6ddb551c463c..c3048a6941e0 100644
--- a/pkgs/by-name/va/vaultwarden/webvault.nix
+++ b/pkgs/by-name/va/vaultwarden/webvault.nix
@@ -19,8 +19,8 @@ buildNpmPackage rec {
     hash = "sha256-yX6Lf+7q9ptVAlx0q0Z55GnKhvAIjYvvvKR1ZZroWeo=";
   };
 
-  npmDepsFetcherVersion = 3;
-  npmDepsHash = "sha256-8wjt5wnJG4S4EeGWGxbo6Bwt76GIqrSiwqwwwQ17Y5Y=";
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-WRxlvkgWboO0ukUHgjC5CrfgfwnmUfDXI4r5dx9CKww=";
 
   nativeBuildInputs = [
     python3
