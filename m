From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mautrix-meta: add mautrix-instagram binary build
Date: Tue, 11 Aug 2026 03:56:16 +0000
Message-ID: <551341.patch.fe3267a102c0@nixpkgs.nixlore.dev>
In-Reply-To: <551341@nixpkgs.nixlore.dev>
References: <551341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551341/commits/fe3267a102c06c5aa295dc42cdcf0d2cf7507af8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 855c95817188cf9cc4ba4d916399c192c8788df9)
---
 pkgs/by-name/ma/mautrix-meta/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 437f5622a114..5a7ce245476b 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -18,7 +18,10 @@ buildGoModule rec {
   version = "26.05";
   tag = "v0.2605.0";
 
-  subPackages = [ "cmd/mautrix-meta" ];
+  subPackages = [
+    "cmd/mautrix-meta"
+    "cmd/mautrix-instagram"
+  ];
 
   src = fetchFromGitHub {
     owner = "mautrix";
