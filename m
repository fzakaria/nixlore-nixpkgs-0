From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shrinkray: 25.9.1-unstable-2025-09-11 -> 26.1.1.0
Date: Fri, 26 Dec 2025 14:18:16 +0000
Message-ID: <474344.patch.e163b70a40a8@nixpkgs.nixlore.dev>
In-Reply-To: <474344@nixpkgs.nixlore.dev>
References: <474344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474344/commits/e163b70a40a88fa9f14f3d3d22a4a57ae10b704c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shrinkray/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shrinkray/package.nix b/pkgs/by-name/sh/shrinkray/package.nix
index f2fda3fa9453..b3629df5597f 100644
--- a/pkgs/by-name/sh/shrinkray/package.nix
+++ b/pkgs/by-name/sh/shrinkray/package.nix
@@ -8,7 +8,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "shrinkray";
-  version = "25.9.1-unstable-2025-09-11";
+  version = "26.1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
