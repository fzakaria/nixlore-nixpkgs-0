From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt-extras: 2025-06-15 -> 2025-07-06
Date: Fri, 18 Jul 2025 20:17:47 +0000
Message-ID: <426477.patch.1b754ab08bf1@nixpkgs.nixlore.dev>
In-Reply-To: <426477@nixpkgs.nixlore.dev>
References: <426477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426477/commits/1b754ab08bf1e866d7f4413ac1d912f1ee0863ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt-extras/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sbt-extras/package.nix b/pkgs/by-name/sb/sbt-extras/package.nix
index 1b0cd3040e47..6d1faea9c37a 100644
--- a/pkgs/by-name/sb/sbt-extras/package.nix
+++ b/pkgs/by-name/sb/sbt-extras/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation rec {
   pname = "sbt-extras";
-  rev = "b317f2ef85a28d8e1ee1566a1ad7937b2c3888ec";
-  version = "2025-06-15";
+  rev = "d7d876d6868ae1d262a7de38cbffbb8521c4233c";
+  version = "2025-07-06";
 
   src = fetchFromGitHub {
     owner = "paulp";
     repo = "sbt-extras";
     inherit rev;
-    sha256 = "xfd/jgGsbkuHrWAujglKlGFtMa3iigzhHZaI5I1XZN4=";
+    sha256 = "zAkuXAjF9JAyvOj5Qk/TYR++9OMrmRA3dxpY086zG48=";
   };
 
   dontBuild = true;
