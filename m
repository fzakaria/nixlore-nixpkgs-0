From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig-shell-completions: 0-unstable-2025-06-29 -> 0-unstable-2025-11-25
Date: Wed, 03 Dec 2025 18:17:48 +0000
Message-ID: <467545.patch.b86f7760b18f@nixpkgs.nixlore.dev>
In-Reply-To: <467545@nixpkgs.nixlore.dev>
References: <467545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467545/commits/b86f7760b18f87ea4db6cd446926d065be03c6d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zig-shell-completions/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zig-shell-completions/package.nix b/pkgs/by-name/zi/zig-shell-completions/package.nix
index ca2e9b50da3b..08a21f7bd948 100644
--- a/pkgs/by-name/zi/zig-shell-completions/package.nix
+++ b/pkgs/by-name/zi/zig-shell-completions/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zig-shell-completions";
-  version = "0-unstable-2025-06-29";
+  version = "0-unstable-2025-11-25";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "ziglang";
     repo = "shell-completions";
-    rev = "4f91bcbe28cec28ff707d5e032333cbdbfa01161";
-    hash = "sha256-4uzM5pFnYf5dTkw3igzWUCYYsBZVTrb/mFf5iHFiGT4=";
+    rev = "c2983a75dcbcaf3a1df74ab563a9bd3c8e7f448e";
+    hash = "sha256-+sV3BitKhALNQys3u+wsMSHTH3QxoRZ1i75fazIgOjQ=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
