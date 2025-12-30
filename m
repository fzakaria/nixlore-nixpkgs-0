From: "Cameron Stevenson" <cameron.stevenson@kaleris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-artifacts-credprovider: add multi-platform support
Date: Tue, 30 Dec 2025 20:26:01 +0000
Message-ID: <475397.patch.64f7d1140537@nixpkgs.nixlore.dev>
In-Reply-To: <475397@nixpkgs.nixlore.dev>
References: <475397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475397/commits/64f7d1140537f29fa61d933cf9fb7dff522a2fa9
X-GitHub-Login: ckstevenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-artifacts-credprovider/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-artifacts-credprovider/package.nix b/pkgs/by-name/az/azure-artifacts-credprovider/package.nix
index 1fe29665fb55..4bf73d07de4b 100644
--- a/pkgs/by-name/az/azure-artifacts-credprovider/package.nix
+++ b/pkgs/by-name/az/azure-artifacts-credprovider/package.nix
@@ -29,6 +29,6 @@ buildDotnetModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ anpin ];
     mainProgram = "CredentialProvider.Microsoft";
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.unix;
   };
 }
