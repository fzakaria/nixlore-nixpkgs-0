From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] electron_44-bin: init at 44.0.0
Date: Wed, 26 Aug 2026 19:03:40 +0000
Message-ID: <556809.patch.22e55955b409@nixpkgs.nixlore.dev>
In-Reply-To: <556809@nixpkgs.nixlore.dev>
References: <556809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556809/commits/22e55955b4092b8470543f9625cad71360b9b49c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.0.0

- Diff: https://github.com/electron/electron/compare/refs/tags/v44.0.0...v43.4.1
---
 pkgs/development/tools/electron/binary/info.json | 9 +++++++++
 pkgs/top-level/all-packages.nix                  | 1 +
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 06ab509d3a84..beb0b94cdd8b 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -48,5 +48,14 @@
             "x86_64-linux": "633a5ae0c2f35c8ef32126fc4a8ce428e39a5f6834a46a9215a342c74a076532"
         },
         "version": "43.5.1"
+    },
+    "44": {
+        "hashes": {
+            "aarch64-darwin": "076d79742986e1b100b69ebecc691cb07368045e54c9087cef631b8622b76a80",
+            "aarch64-linux": "74b6f18bc29c0d52cf8e963c45d476800419097c6f3d53b27c5df335207e52bb",
+            "headers": "0jz1ybp3y9dmv1v39jixf8nnhypi18kjibr763wz44m1adx7q9x3",
+            "x86_64-linux": "d65286d812719f2b4c1a1b806a80f288a1058c89c7b058dae1e03ab25e499446"
+        },
+        "version": "44.0.0"
     }
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4e905968199..15d02038e2f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4749,6 +4749,7 @@ with pkgs;
     electron_41-bin
     electron_42-bin
     electron_43-bin
+    electron_44-bin
     ;
 
   inherit (callPackages ../development/tools/electron/chromedriver { })
