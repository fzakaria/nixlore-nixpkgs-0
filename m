From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dart.sqlite3: add SQLCipher hashes for 3.9.1
Date: Wed, 25 Nov 2026 01:07:01 +0000
Message-ID: <592765.patch.44efab5c7458@nixpkgs.nixlore.dev>
In-Reply-To: <592765@nixpkgs.nixlore.dev>
References: <592765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592765/commits/44efab5c745808f5a6c7809d484f7288fd1375ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c807c6b35552fc4643e838b0943d63fc017169c)
---
 .../compilers/dart/package-source-builders/sqlite3/default.nix  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
index 8f92004ade96..cf592028703e 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
@@ -24,6 +24,8 @@ let
         }.so";
         sha256 =
           {
+            _3_9_1-aarch64-linux = "sha256-scnT0Lcjjc1YKwLNTbyh3x7FtN2HhpJaTauHQOZevVk=";
+            _3_9_1-x86_64-linux = "sha256-4Dw8iqUZzlgb/4jXIDv37xAfh2dQrNTgp78s8FWq4PE=";
             _3_7_0-aarch64-linux = "sha256-XzJyz2ThlbdsvsiORjJuTO2bzi4YbUuwqvC/dspnLvA=";
             _3_7_0-x86_64-linux = "sha256-ncTXhpLnz7shUSvmBkmLknrRpxPAexho/wMEp1Sja3I=";
             _3_5_0-aarch64-linux = "sha256-m2Op1KowdxErQ9nFa1+0TIshwjBSdXdrnlsyO4mULos=";
