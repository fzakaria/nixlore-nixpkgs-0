From: "Salva" <salva.hg01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] cosmic-app-library: 1.1.0 -> 1.2.0
Date: Thu, 09 Jul 2026 11:00:19 +0000
Message-ID: <539947.patch.b272866daafd@nixpkgs.nixlore.dev>
In-Reply-To: <539947@nixpkgs.nixlore.dev>
References: <539947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539947/commits/b272866daafd917dd0cc92e8e7e3911b519a8f6a
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1da53885758b028be4df8b6a9181333ee2cc6cd)
---
 pkgs/by-name/co/cosmic-applibrary/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
index 87e9e75cb8cb..e75829d8b511 100644
--- a/pkgs/by-name/co/cosmic-applibrary/package.nix
+++ b/pkgs/by-name/co/cosmic-applibrary/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-applibrary";
-  version = "1.1.0";
+  version = "1.2.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
