From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifm-web: 4.0.2 -> 4.1.1
Date: Sat, 20 Dec 2025 02:09:47 +0000
Message-ID: <472583.patch.b7019da40c80@nixpkgs.nixlore.dev>
In-Reply-To: <472583@nixpkgs.nixlore.dev>
References: <472583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472583/commits/b7019da40c80e7be839ab2b6a0734e6070223d64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifm-web/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifm-web/package.nix b/pkgs/by-name/if/ifm-web/package.nix
index 330334cb4284..b8b87efe9c82 100644
--- a/pkgs/by-name/if/ifm-web/package.nix
+++ b/pkgs/by-name/if/ifm-web/package.nix
@@ -7,10 +7,10 @@
   nixosTests,
 }:
 let
-  version = "4.0.2";
+  version = "4.1.1";
   src = fetchurl {
     url = "https://github.com/misterunknown/ifm/releases/download/v${version}/cdn.ifm.php";
-    hash = "sha256-37WbRM6D7JGmd//06zMhxMGIh8ioY8vRUmxX4OHgqBE=";
+    hash = "sha256-io4HOtOe4J8J9Il+64eboIIwBXLWyXdv2OIBVKW+qS0=";
   };
 
   serve_script = writeShellScript "ifm-serve" ''
