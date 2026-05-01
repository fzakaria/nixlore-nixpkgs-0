From: "miampf" <miampf@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.confcom: update maintainer
Date: Fri, 01 May 2026 08:40:22 +0000
Message-ID: <515343.patch.d7c03e3a489f@nixpkgs.nixlore.dev>
In-Reply-To: <515343@nixpkgs.nixlore.dev>
References: <515343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515343/commits/d7c03e3a489f2b8fae3bd25fd5aae966b19fc499
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 343cd12664af..a0255abdd3c1 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -192,7 +192,7 @@
       chmod +x $out/${python3.sitePackages}/azext_confcom/bin/genpolicy-linux
     '';
     meta = {
-      maintainers = with lib.maintainers; [ miampf ];
+      maintainers = [ ];
       platforms = lib.platforms.linux; # confcom is linux only
     };
   };
