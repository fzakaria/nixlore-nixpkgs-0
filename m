From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak6-client: 6.0.0-beta5 -> 6.0.0-beta5.1
Date: Mon, 09 Nov 2026 21:34:00 +0000
Message-ID: <585708.patch.f029aad89995@nixpkgs.nixlore.dev>
In-Reply-To: <585708@nixpkgs.nixlore.dev>
References: <585708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585708/commits/f029aad899952f00d996e5fade2e9e9800859f74
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak6-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index f2fcdcc63353..eb37db05a87a 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -36,11 +36,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "teamspeak6-client";
-  version = "6.0.0-beta5";
+  version = "6.0.0-beta5.1";
 
   src = fetchurl {
     url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.xz";
-    hash = "sha256-OURyol7pwkGcRKXnGkAcIb/+zy/csn++IXPQ//0YdaQ=";
+    hash = "sha256-92zkjHTj9N+KKrTW0GXXu0G119KuxCLNXdsRO+iwwZM=";
   };
 
   sourceRoot = ".";
