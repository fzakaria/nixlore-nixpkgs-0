From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] electron_45-bin: init at 45.2.3
Date: Sun, 01 Nov 2026 02:14:22 +0000
Message-ID: <581617.patch.2cafd8569c86@nixpkgs.nixlore.dev>
In-Reply-To: <581617@nixpkgs.nixlore.dev>
References: <581617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581617/commits/2cafd8569c866c871ce00b7037f20e2022f3f8e8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.2.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.0.0...v45.2.3
---
 pkgs/development/tools/electron/binary/info.json | 10 ++++++++++
 pkgs/top-level/all-packages.nix                  |  1 +
 2 files changed, 11 insertions(+)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index cfadfe1f02c2..30e7b458eef6 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -74,5 +74,15 @@
             "x86_64-linux": "d2f9319dc81d6786c684a80f63d728421761f55a27a3ae3bd373250f0f40fdca"
         },
         "version": "44.10.2"
+    },
+    "45": {
+        "hashes": {
+            "aarch64-darwin": "4d7c429064087a47b855d9bd06c76ead4819b7f02b385de232d4a5c37ecef55f",
+            "aarch64-linux": "397c060fd9da99ab72b78787d65545b432fcadf13ef6c96658e4f525692aae0f",
+            "headers": "0jpkayhvf7779fch0z85cwkpkx0x6vddbixlx6cch3xfj2xfvkqx",
+            "x86_64-darwin": "d87323533cc8750ef177e5b48058f7a8b381f677d4e103cc63360006c08829c2",
+            "x86_64-linux": "a87fe741f6d121285117e574da6c9a2e65210d410123bbc04713b099add0263b"
+        },
+        "version": "45.2.3"
     }
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f45372bf9f97..c1e684e88a83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5127,6 +5127,7 @@ with pkgs;
     electron_42-bin
     electron_43-bin
     electron_44-bin
+    electron_45-bin
     ;
 
   inherit (callPackages ../development/tools/electron/chromedriver { })
