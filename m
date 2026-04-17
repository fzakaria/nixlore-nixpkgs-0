From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odiff: 4.3.3 -> 4.3.8
Date: Fri, 17 Apr 2026 17:20:22 +0000
Message-ID: <510968.patch.86c5e37e7eec@nixpkgs.nixlore.dev>
In-Reply-To: <510968@nixpkgs.nixlore.dev>
References: <510968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510968/commits/86c5e37e7eec679b4d78c387a7f27c575b1c3955
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dmtrKovalenko/odiff/releases/tag/v4.3.8
Diff: https://github.com/dmtrKovalenko/odiff/compare/v4.3.3...v4.3.8
---
 pkgs/by-name/od/odiff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odiff/package.nix b/pkgs/by-name/od/odiff/package.nix
index 725f65df6b24..6b8f7771d0ef 100644
--- a/pkgs/by-name/od/odiff/package.nix
+++ b/pkgs/by-name/od/odiff/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odiff";
-  version = "4.3.3";
+  version = "4.3.8";
 
   src = fetchFromGitHub {
     owner = "dmtrKovalenko";
     repo = "odiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5x03mpqBllfEVBGMspcC/ljC6PrSXQgU2j+eKfHu6PM=";
+    hash = "sha256-YiyhhVV73XfVoYCRcYU7PL+Vrcwaf2FINH0W+Ejcu4Q=";
   };
 
   postConfigure = ''
