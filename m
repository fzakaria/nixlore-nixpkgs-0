From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spearspray: 2.0.0-unstable-2025-08-25 -> 2.0.0
Date: Mon, 29 Dec 2025 13:05:55 +0000
Message-ID: <475040.patch.4c63e4275d06@nixpkgs.nixlore.dev>
In-Reply-To: <475040@nixpkgs.nixlore.dev>
References: <475040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475040/commits/4c63e4275d06b805833b945bcdb430a528f75f87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spearspray/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spearspray/package.nix b/pkgs/by-name/sp/spearspray/package.nix
index 6ed536a4af2f..413bb6ee28d0 100644
--- a/pkgs/by-name/sp/spearspray/package.nix
+++ b/pkgs/by-name/sp/spearspray/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "spearspray";
-  version = "2.0.0-unstable-2025-08-25";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
