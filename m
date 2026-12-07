From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] docker-compose: 5.7.0 -> 5.7.1
Date: Mon, 07 Dec 2026 13:05:49 +0000
Message-ID: <598759.patch.293381ecf053@nixpkgs.nixlore.dev>
In-Reply-To: <598759@nixpkgs.nixlore.dev>
References: <598759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598759/commits/293381ecf053c5936ae378c0e3112e93a82af961
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a24f5e8569ac1fcfa871d3db661ba66a99ab8618)
---
 pkgs/by-name/do/docker-compose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docker-compose/package.nix b/pkgs/by-name/do/docker-compose/package.nix
index c7d48b564414..5cb685cf78b1 100644
--- a/pkgs/by-name/do/docker-compose/package.nix
+++ b/pkgs/by-name/do/docker-compose/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "docker-compose";
-  version = "5.7.0";
+  version = "5.7.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GMXHVWZaJ/fx/jhe3HOkLaKIRHvjiUvlrq9/FrWde6M=";
+    hash = "sha256-wLs2QPEP2lmB4rh5qktE4f7g1PefET5ftY9IgPzkSZs=";
   };
 
-  vendorHash = "sha256-FWTZtRToK47uii081j9PeW+Jkjd4kMTL3sU6FNH8OAg=";
+  vendorHash = "sha256-piqswZpDyIgiYhBFy0g+5tWgzBlahhcOYM7cFFbrAFE=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
