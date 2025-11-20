From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] swaglyrics: unstable-2021-06-17 -> 1.2.2-unstable-2021-06-17
Date: Thu, 20 Nov 2025 20:51:08 +0000
Message-ID: <463552.patch.11f7d78e06a6@nixpkgs.nixlore.dev>
In-Reply-To: <463552@nixpkgs.nixlore.dev>
References: <463552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463552/commits/11f7d78e06a66624da0ec5f9ad243e5fb985db9c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaglyrics/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swaglyrics/package.nix b/pkgs/by-name/sw/swaglyrics/package.nix
index 5c4e6031286b..694df9581774 100644
--- a/pkgs/by-name/sw/swaglyrics/package.nix
+++ b/pkgs/by-name/sw/swaglyrics/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "swaglyrics";
-  version = "unstable-2021-06-17";
+  version = "1.2.2-unstable-2021-06-17";
   pyproject = true;
 
   src = fetchFromGitHub {
