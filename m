From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dasbus: unstable-11-10-2022 -> 1.7
Date: Sat, 23 Aug 2025 22:54:31 +0000
Message-ID: <436307.patch.dea85633771b@nixpkgs.nixlore.dev>
In-Reply-To: <436307@nixpkgs.nixlore.dev>
References: <436307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436307/commits/dea85633771b41f1be0f87049a8c40ccd9f6fe3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dasbus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dasbus/default.nix b/pkgs/development/python-modules/dasbus/default.nix
index 93f167bd0a14..8ba730d51bef 100644
--- a/pkgs/development/python-modules/dasbus/default.nix
+++ b/pkgs/development/python-modules/dasbus/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "dasbus";
-  version = "unstable-11-10-2022";
+  version = "1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
