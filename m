From: "Haris" <git@haris.paris>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-core: update pinned versions 2.17 & 2.18
Date: Sat, 08 Nov 2025 17:33:49 +0000
Message-ID: <459815.patch.1e4153ab3b58@nixpkgs.nixlore.dev>
In-Reply-To: <459815@nixpkgs.nixlore.dev>
References: <459815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459815/commits/1e4153ab3b584a0d6bd8429c892b7483d8edf898
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ansible-core 2.17 updated to latest patch version 2.17.14
- ansible-core 2.18 updated to latest patch version 2.18.11
---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e075871330c..e8f9ec9684af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6044,21 +6044,21 @@ with pkgs;
   ansible_2_19 = python3Packages.toPythonApplication python3Packages.ansible-core;
   ansible_2_18 = python3Packages.toPythonApplication (
     python3Packages.ansible-core.overridePythonAttrs (oldAttrs: rec {
-      version = "2.18.8";
+      version = "2.18.11";
       src = fetchPypi {
         pname = "ansible_core";
         inherit version;
-        hash = "sha256-sHZiFalqR845kz0n4emWyivrVM8bOQfHQtNckTsfeM0=";
+        hash = "sha256-4eZhFVnXMOlalFaJXo4VfDeOl8R50d2CmeJaiWib/Z8=";
       };
     })
   );
   ansible_2_17 = python3Packages.toPythonApplication (
     python3Packages.ansible-core.overridePythonAttrs (oldAttrs: rec {
-      version = "2.17.8";
+      version = "2.17.14";
       src = fetchPypi {
         pname = "ansible_core";
         inherit version;
-        hash = "sha256-Ob6KeYaix9NgabDZciC8L2eDxl/qfG1+Di0A0ayK+Hc=";
+        hash = "sha256-fBf+45+MKdcOMoKn6cEL1w1c1P0T3f/F3KpSrb0UL/g=";
       };
     })
   );
