From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librelane: 3.0.0.dev47-unstable-2026-01-12 -> 3.0.0.dev47
Date: Wed, 21 Jan 2026 13:06:35 +0000
Message-ID: <482272.patch.08675b9d6a09@nixpkgs.nixlore.dev>
In-Reply-To: <482272@nixpkgs.nixlore.dev>
References: <482272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482272/commits/08675b9d6a09781e116e8f694af6ec3c0f8866e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librelane/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index e0dc5de554e7..39d9c0b85b1f 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -22,7 +22,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "librelane";
-  version = "3.0.0.dev47-unstable-2026-01-12";
+  version = "3.0.0.dev47";
   pyproject = true;
 
   src = fetchFromGitHub {
