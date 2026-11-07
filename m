From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fd: 10.5.1 -> 10.5.2
Date: Sat, 07 Nov 2026 08:06:37 +0000
Message-ID: <584326.patch.17dec5a58aee@nixpkgs.nixlore.dev>
In-Reply-To: <584326@nixpkgs.nixlore.dev>
References: <584326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584326/commits/17dec5a58aee8056197f05818ef07e7405a7b96f
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sharkdp/fd/releases/tag/v10.5.2
Diff: https://github.com/sharkdp/fd/compare/v10.5.1...v10.5.2
---
 pkgs/by-name/fd/fd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fd/fd/package.nix b/pkgs/by-name/fd/fd/package.nix
index 60f9672532cb..50a8e742f201 100644
--- a/pkgs/by-name/fd/fd/package.nix
+++ b/pkgs/by-name/fd/fd/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fd";
-  version = "10.5.1";
+  version = "10.5.2";
 
   src = fetchFromGitHub {
     owner = "sharkdp";
     repo = "fd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-t05xudeErozrd0/2c3jk2w5gjpooIaydK24sNLXpGBk=";
+    hash = "sha256-ItdMZ7tsXgaf4ggFIH4CViMcKQMBymOi5cJN+HJAW5k=";
   };
 
-  cargoHash = "sha256-hzgExvOlMa3l6/ti1lpLD3WBYEKn5ayTxbiXaM/dnOE=";
+  cargoHash = "sha256-Yg/bd0utsPAhOXF8QVNBT68EuGC8iprVvuMOGe72wzs=";
 
   nativeBuildInputs = [ installShellFiles ];
 
