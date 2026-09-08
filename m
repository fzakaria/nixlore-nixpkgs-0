From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-swallow: fix version
Date: Tue, 08 Sep 2026 00:17:29 +0000
Message-ID: <561095.patch.410ec0806c0f@nixpkgs.nixlore.dev>
In-Reply-To: <561095@nixpkgs.nixlore.dev>
References: <561095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561095/commits/410ec0806c0f761fe27c6266193242739e17e452
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-swallow/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-swallow/package.nix b/pkgs/by-name/i3/i3-swallow/package.nix
index d3a7637d7df6..ce46dd08ad51 100644
--- a/pkgs/by-name/i3/i3-swallow/package.nix
+++ b/pkgs/by-name/i3/i3-swallow/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "i3-swallow";
-  version = "unstable-2022-02-19";
+  version = "0-unstable-2022-02-18";
 
   pyproject = true;
 
