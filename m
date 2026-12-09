From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: 4.1.4 -> 4.1.5
Date: Wed, 09 Dec 2026 08:21:32 +0000
Message-ID: <599734.patch.259a04388bda@nixpkgs.nixlore.dev>
In-Reply-To: <599734@nixpkgs.nixlore.dev>
References: <599734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599734/commits/259a04388bda1963da0f0219de08385507abf110
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19417709561cd34086081d06f3a80570f69f940b)
---
 pkgs/applications/networking/p2p/transmission/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index ddd13929b4ef..94fe4c53e102 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -86,13 +86,13 @@ stdenv.mkDerivation (
   in
   {
     pname = "transmission";
-    version = "4.1.4";
+    version = "4.1.5";
 
     src = fetchFromGitHub {
       owner = "transmission";
       repo = "transmission";
       tag = finalAttrs.version;
-      hash = "sha256-gkb0Hl+ZVBhQCQSMapllRhoz4uK/lSv6o+Abpvxpyrs=";
+      hash = "sha256-DyRR1UFCGYBfuA/TCTh79m/hylfQLTmDM1j04chCQR0=";
       fetchSubmodules = true;
     };
 
