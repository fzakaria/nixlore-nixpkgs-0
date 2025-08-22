From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-visualize: 1.0.5-unstable-2024-01-17 -> 1.0.4
Date: Fri, 22 Aug 2025 21:13:15 +0000
Message-ID: <435985.patch.ca416427eace@nixpkgs.nixlore.dev>
In-Reply-To: <435985@nixpkgs.nixlore.dev>
References: <435985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435985/commits/ca416427eace1d32fe689fd1a405a3cd70922413
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-visualize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix-visualize/default.nix b/pkgs/tools/package-management/nix-visualize/default.nix
index 0dfc01a198e7..9517f8048780 100644
--- a/pkgs/tools/package-management/nix-visualize/default.nix
+++ b/pkgs/tools/package-management/nix-visualize/default.nix
@@ -11,7 +11,7 @@
 }:
 
 python.pkgs.buildPythonApplication {
-  version = "1.0.5-unstable-2024-01-17";
+  version = "1.0.4";
   pname = "nix-visualize";
   pyproject = true;
 
