From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] escrotum: unstable-2020-12-07 -> 1.0.1
Date: Mon, 01 Sep 2025 16:16:32 +0000
Message-ID: <439247.patch.5a7e8e589420@nixpkgs.nixlore.dev>
In-Reply-To: <439247@nixpkgs.nixlore.dev>
References: <439247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439247/commits/5a7e8e589420e90815f394f6f193d17818038001
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/escrotum/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/es/escrotum/package.nix b/pkgs/by-name/es/escrotum/package.nix
index 87a42a0f18df..4b9fc0c866c1 100644
--- a/pkgs/by-name/es/escrotum/package.nix
+++ b/pkgs/by-name/es/escrotum/package.nix
@@ -11,7 +11,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "escrotum";
-  version = "unstable-2020-12-07";
+  version = "1.0.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
