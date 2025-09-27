From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hushboard: unstable-2021-03-17 -> 0-unstable-2024-04-28
Date: Sat, 27 Sep 2025 10:02:30 +0000
Message-ID: <446600.patch.0fac624134b1@nixpkgs.nixlore.dev>
In-Reply-To: <446600@nixpkgs.nixlore.dev>
References: <446600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446600/commits/0fac624134b1e9828dac928b838a783ececd28d8
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hushboard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hushboard/package.nix b/pkgs/by-name/hu/hushboard/package.nix
index 990f03f3f845..9100ced60c3b 100644
--- a/pkgs/by-name/hu/hushboard/package.nix
+++ b/pkgs/by-name/hu/hushboard/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "hushboard";
-  version = "unstable-2021-03-17";
+  version = "0-unstable-2024-04-28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stuartlangridge";
     repo = "hushboard";
-    rev = "c16611c539be111891116a737b02c5fb359ad1fc";
-    sha256 = "06jav6j0bsxhawrq31cnls8zpf80fpwk0cak5s82js6wl4vw2582";
+    rev = "13f5e62add99355f90798006742f62397be8be0c";
+    hash = "sha256-z5ZSqcdKUHWt7kgW7ISZJei2YzVZHJGOqJ2IXv3qiWQ=";
   };
 
   build-system = with python3Packages; [ setuptools ];
