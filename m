From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getopt: use --ipv4 for src
Date: Thu, 05 Mar 2026 14:28:55 +0000
Message-ID: <496904.patch.731b18d94b25@nixpkgs.nixlore.dev>
In-Reply-To: <496904@nixpkgs.nixlore.dev>
References: <496904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496904/commits/731b18d94b25d85048027da6c02e4eb2cf7cea91
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ge/getopt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/getopt/package.nix b/pkgs/by-name/ge/getopt/package.nix
index 27014776c148..6d563a1f7086 100644
--- a/pkgs/by-name/ge/getopt/package.nix
+++ b/pkgs/by-name/ge/getopt/package.nix
@@ -9,6 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.1.6";
   src = fetchurl {
     url = "https://frodo.looijaard.name/system/files/software/getopt/getopt-${finalAttrs.version}.tar.gz";
+    curlOpts = "--ipv4";
     sha256 = "1zn5kp8ar853rin0ay2j3p17blxy16agpp8wi8wfg4x98b31vgyh";
   };
 
