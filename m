From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify-cli-linux: 1.9.1 -> 2.1.0
Date: Thu, 04 Dec 2025 08:15:12 +0000
Message-ID: <467765.patch.5bb8912aa797@nixpkgs.nixlore.dev>
In-Reply-To: <467765@nixpkgs.nixlore.dev>
References: <467765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467765/commits/5bb8912aa79748ae5df212b8d1363d6a1da64497
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-cli-linux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-cli-linux/package.nix b/pkgs/by-name/sp/spotify-cli-linux/package.nix
index a10c8fce1e91..735fa079e792 100644
--- a/pkgs/by-name/sp/spotify-cli-linux/package.nix
+++ b/pkgs/by-name/sp/spotify-cli-linux/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "spotify-cli-linux";
-  version = "1.9.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pwittchen";
     repo = "spotify-cli-linux";
     tag = "v${version}";
-    hash = "sha256-Ko/as7wiBHawmyag9jFZqpPUZhb3p1+oYcl+26XyBZk=";
+    hash = "sha256-YWUWUFuZCKLPzlEg3BdH3vv24GnojkZxxGae9BOq4RE=";
   };
 
   preBuild = ''
