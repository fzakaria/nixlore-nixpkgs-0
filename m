From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] atlantis: add tebriel as maintainer
Date: Thu, 11 Jun 2026 18:35:46 +0000
Message-ID: <530818.patch.07326a1b89fe@nixpkgs.nixlore.dev>
In-Reply-To: <530818@nixpkgs.nixlore.dev>
References: <530818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530818/commits/07326a1b89fe1eab82c001824f95c02eaec3210e
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5ac34418634f93cb59bb7d9da2410ce611282e0)
---
 pkgs/by-name/at/atlantis/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atlantis/package.nix b/pkgs/by-name/at/atlantis/package.nix
index aca78bd5970e..c81ee93a920a 100644
--- a/pkgs/by-name/at/atlantis/package.nix
+++ b/pkgs/by-name/at/atlantis/package.nix
@@ -35,6 +35,8 @@ buildGoModule (finalAttrs: {
     description = "Terraform Pull Request Automation";
     mainProgram = "atlantis";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      tebriel
+    ];
   };
 })
