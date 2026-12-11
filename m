From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyparty: 1.20.28 -> 1.20.29
Date: Fri, 11 Dec 2026 09:01:06 +0000
Message-ID: <600687.patch.dc43abd8e1f2@nixpkgs.nixlore.dev>
In-Reply-To: <600687@nixpkgs.nixlore.dev>
References: <600687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600687/commits/dc43abd8e1f271fc548d41e56f01f171eaf64654
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bda3d3d0c0513cb2967bacec9492429ae33fc006)
---
 pkgs/by-name/co/copyparty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 746a71146469..a9c049c8781b 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -71,11 +71,11 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "copyparty${nameSuffix}";
-  version = "1.20.28";
+  version = "1.20.29";
 
   src = fetchurl {
     url = "https://github.com/9001/copyparty/releases/download/v${version}/copyparty-${version}.tar.gz";
-    hash = "sha256-0CidlUsY8DP3+SQCIegf3Kktix4aqdb+btbA/wt2K28=";
+    hash = "sha256-1p29BgkS9t/5LMyG8vL6zS4ycsz/rxgZavNefWIMnwE=";
   };
 
   pyproject = true;
