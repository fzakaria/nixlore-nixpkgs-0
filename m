From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kubebuilder: add anthr76 to maintainers
Date: Thu, 05 Nov 2026 00:41:00 +0000
Message-ID: <583397.patch.666964ef329e@nixpkgs.nixlore.dev>
In-Reply-To: <583397@nixpkgs.nixlore.dev>
References: <583397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583397/commits/666964ef329e811b714925678f7aeefeac2de2c8
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <hello@anthonyrabbito.com>
---
 pkgs/by-name/ku/kubebuilder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index 70db72337fe5..5f644575aa21 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -71,6 +71,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       hythera
+      anthr76
     ];
   };
 })
