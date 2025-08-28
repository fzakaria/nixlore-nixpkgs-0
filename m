From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crowbar: unstable-2020-04-23 -> 4.2
Date: Thu, 28 Aug 2025 04:35:44 +0000
Message-ID: <437781.patch.3aa427fe4469@nixpkgs.nixlore.dev>
In-Reply-To: <437781@nixpkgs.nixlore.dev>
References: <437781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437781/commits/3aa427fe44691b5d6c24907845a6e7133f014ae2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crowbar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crowbar/package.nix b/pkgs/by-name/cr/crowbar/package.nix
index a70ad5032a5f..b5f69eae723f 100644
--- a/pkgs/by-name/cr/crowbar/package.nix
+++ b/pkgs/by-name/cr/crowbar/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "crowbar";
-  version = "unstable-2020-04-23";
+  version = "4.2";
   format = "pyproject";
 
   src = fetchFromGitHub {
