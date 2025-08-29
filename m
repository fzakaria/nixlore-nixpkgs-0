From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxboxlauncher: 0.2.1 -> 0.2.3
Date: Fri, 29 Aug 2025 10:10:53 +0000
Message-ID: <438206.patch.f020b4ee4a14@nixpkgs.nixlore.dev>
In-Reply-To: <438206@nixpkgs.nixlore.dev>
References: <438206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438206/commits/f020b4ee4a1405528e3ec3060c2dc91cbf982b9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxboxlauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxboxlauncher/package.nix b/pkgs/by-name/fl/fluxboxlauncher/package.nix
index 9c1bedd38edd..0b9afde3cb00 100644
--- a/pkgs/by-name/fl/fluxboxlauncher/package.nix
+++ b/pkgs/by-name/fl/fluxboxlauncher/package.nix
@@ -15,7 +15,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "fluxboxlauncher";
-  version = "0.2.1";
+  version = "0.2.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
