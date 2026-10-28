From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hl-log-viewer: 0.36.3 -> 0.36.5
Date: Wed, 28 Oct 2026 00:42:31 +0000
Message-ID: <579866.patch.ebec49924df9@nixpkgs.nixlore.dev>
In-Reply-To: <579866@nixpkgs.nixlore.dev>
References: <579866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579866/commits/ebec49924df9c936fa5e64620f4f36d160b3f975
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hl/hl-log-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hl/hl-log-viewer/package.nix b/pkgs/by-name/hl/hl-log-viewer/package.nix
index cad200fb82fc..86ec327a1ca4 100644
--- a/pkgs/by-name/hl/hl-log-viewer/package.nix
+++ b/pkgs/by-name/hl/hl-log-viewer/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hl-log-viewer";
-  version = "0.36.3";
+  version = "0.36.5";
 
   src = fetchFromGitHub {
     owner = "pamburus";
     repo = "hl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Azt1jfBZP7N5ZAgdY2Hww6nt5ty2VEKZpaHZDodP/zM=";
+    hash = "sha256-YlLhywtiKWNy5jvvvD06xaFEA07vQ294PhCENC1PxU0=";
   };
 
-  cargoHash = "sha256-RXIXoF3z2Zleje1OakHXQxPmNkRcqHjINRZYqMXS8U0=";
+  cargoHash = "sha256-GNguzeXbwpjIR8XgP3uXFtAATk9jlgaiXm4ThtUDrhc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
