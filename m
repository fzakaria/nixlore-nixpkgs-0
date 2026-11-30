From: "Blind Guess Senior" <94767867+Blind-Guess-Senior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-musicfox: 5.1.0 -> 5.2.1
Date: Mon, 30 Nov 2026 08:21:28 +0000
Message-ID: <595456.patch.50303fb136e2@nixpkgs.nixlore.dev>
In-Reply-To: <595456@nixpkgs.nixlore.dev>
References: <595456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595456/commits/50303fb136e2c3c83001c852230629db918fded4
X-GitHub-Login: Blind-Guess-Senior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-musicfox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-musicfox/package.nix b/pkgs/by-name/go/go-musicfox/package.nix
index a1fb200e0e37..4553f71392e9 100644
--- a/pkgs/by-name/go/go-musicfox/package.nix
+++ b/pkgs/by-name/go/go-musicfox/package.nix
@@ -11,18 +11,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-musicfox";
-  version = "5.1.0";
+  version = "5.2.1";
 
   src = fetchFromGitHub {
     owner = "go-musicfox";
     repo = "go-musicfox";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gM3gnUbevPSa2gmiC0DGYPrVRtwHF2TQB0Hu99ISVU8=";
+    hash = "sha256-YGMHA7IRvReKO8PKlqKsMvWXsjDDq9Ym6WGWiSURORM=";
   };
 
   deleteVendor = true;
 
-  vendorHash = "sha256-+lmsd7fqdlKxxXGh6Zwl9xtNXPZrR3xqgROzI9L4xls=";
+  vendorHash = "sha256-g7CzKiukHY4DrUKDMinpYmuhGE27g5QFVYgvXyaQsQ4=";
 
   subPackages = [ "cmd/musicfox.go" ];
 
