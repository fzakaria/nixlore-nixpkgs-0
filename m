From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifm-web: 4.1.1 -> 4.1.2
Date: Thu, 20 Aug 2026 18:17:11 +0000
Message-ID: <554772.patch.805d21d7f9cd@nixpkgs.nixlore.dev>
In-Reply-To: <554772@nixpkgs.nixlore.dev>
References: <554772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554772/commits/805d21d7f9cdea2c9124666c7194a06e5399256d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifm-web/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifm-web/package.nix b/pkgs/by-name/if/ifm-web/package.nix
index b8b87efe9c82..b9d84eb75dff 100644
--- a/pkgs/by-name/if/ifm-web/package.nix
+++ b/pkgs/by-name/if/ifm-web/package.nix
@@ -7,10 +7,10 @@
   nixosTests,
 }:
 let
-  version = "4.1.1";
+  version = "4.1.2";
   src = fetchurl {
     url = "https://github.com/misterunknown/ifm/releases/download/v${version}/cdn.ifm.php";
-    hash = "sha256-io4HOtOe4J8J9Il+64eboIIwBXLWyXdv2OIBVKW+qS0=";
+    hash = "sha256-6oLCArDCHfsXbLfij6+9/NGACFqxfUBGRvOdCW1x6Fo=";
   };
 
   serve_script = writeShellScript "ifm-serve" ''
