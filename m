From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weevely: 4.0.2-unstable-2024-04-29 -> 4.0.3
Date: Fri, 22 Aug 2025 09:56:55 +0000
Message-ID: <435840.patch.1e519680c7eb@nixpkgs.nixlore.dev>
In-Reply-To: <435840@nixpkgs.nixlore.dev>
References: <435840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435840/commits/1e519680c7eb5767c725cd4c61c55d6e09660b3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weevely/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weevely/package.nix b/pkgs/by-name/we/weevely/package.nix
index ba72ac83cfb5..7fb26c9be7db 100644
--- a/pkgs/by-name/we/weevely/package.nix
+++ b/pkgs/by-name/we/weevely/package.nix
@@ -9,7 +9,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "weevely";
-  version = "4.0.2-unstable-2024-04-29";
+  version = "4.0.3";
   pyproject = false;
 
   src = fetchFromGitHub {
