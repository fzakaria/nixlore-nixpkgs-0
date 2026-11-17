From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leetgo: 1.4.19 -> 1.5.2
Date: Tue, 17 Nov 2026 05:58:25 +0000
Message-ID: <589345.patch.9b7fbda448ba@nixpkgs.nixlore.dev>
In-Reply-To: <589345@nixpkgs.nixlore.dev>
References: <589345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589345/commits/9b7fbda448bab6b3ea7243128ae9953fa1e07dbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leetgo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leetgo/package.nix b/pkgs/by-name/le/leetgo/package.nix
index 0abf6e436346..83a42bf2e008 100644
--- a/pkgs/by-name/le/leetgo/package.nix
+++ b/pkgs/by-name/le/leetgo/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "leetgo";
-  version = "1.4.19";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "leetgo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ndepxGGT7cS6hriTFye0sFDTuSlHFG0DKe3KHdfhIxM=";
+    hash = "sha256-mHZ5wyl0uyuC/Zg3ZAwK313tAIRxAm34JScbfD2x8Sg=";
   };
 
-  vendorHash = "sha256-d+/XnkVODIg8tyiEUU+/01l8rKj7e6NeIEyWbvJ2Cyw=";
+  vendorHash = "sha256-76+VsB1tHkMNL6Yzd2Zl+o+GiVgMAhf2XFQkErLA2lQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
