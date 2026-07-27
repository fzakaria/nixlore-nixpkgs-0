From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hercules: 4.8 -> 4.9.1
Date: Mon, 27 Jul 2026 21:48:52 +0000
Message-ID: <546452.patch.8848a323ce24@nixpkgs.nixlore.dev>
In-Reply-To: <546452@nixpkgs.nixlore.dev>
References: <546452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546452/commits/8848a323ce24dbc4cd0fd70848b0f4d2cb0ff3e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed20164679d7997c2e531a667051855f4b29d3a7)
---
 pkgs/by-name/he/hercules/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/hercules/package.nix b/pkgs/by-name/he/hercules/package.nix
index 1bd6b9ecbd62..b203900abb0a 100644
--- a/pkgs/by-name/he/hercules/package.nix
+++ b/pkgs/by-name/he/hercules/package.nix
@@ -108,13 +108,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hercules";
-  version = "4.8";
+  version = "4.9.1";
 
   src = fetchFromGitHub {
     owner = "SDL-Hercules-390";
     repo = "hyperion";
     rev = "Release_${finalAttrs.version}";
-    hash = "sha256-3Go5m4/K8d4Vu7Yi8ULQpX83d44fu9XzmG/gClWeUKo=";
+    hash = "sha256-+ti94ubU7CdXRyatvneUES+qaMLwHmdtq04WRu7UiiY=";
   };
 
   postPatch = ''
