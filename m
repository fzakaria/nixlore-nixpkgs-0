From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rexi: 1.2.1-unstable-2026-06-23 -> 1.2.1
Date: Fri, 20 Nov 2026 04:39:00 +0000
Message-ID: <590736.patch.f65430697b38@nixpkgs.nixlore.dev>
In-Reply-To: <590736@nixpkgs.nixlore.dev>
References: <590736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590736/commits/f65430697b38cf83ac6d18540108a43ef113f41e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rexi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/rexi/package.nix b/pkgs/by-name/re/rexi/package.nix
index c3ec68b88149..c3af862d7270 100644
--- a/pkgs/by-name/re/rexi/package.nix
+++ b/pkgs/by-name/re/rexi/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rexi";
-  version = "1.2.1-unstable-2026-06-23";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
