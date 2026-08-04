From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedtest-go: 1.7.10 -> 1.7.11
Date: Tue, 04 Aug 2026 00:35:57 +0000
Message-ID: <548980.patch.9a54299580b3@nixpkgs.nixlore.dev>
In-Reply-To: <548980@nixpkgs.nixlore.dev>
References: <548980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548980/commits/9a54299580b3fa131236131a6023b4955f2db653
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedtest-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/speedtest-go/package.nix b/pkgs/by-name/sp/speedtest-go/package.nix
index 540d1b1ed879..e2bd76d4b4f3 100644
--- a/pkgs/by-name/sp/speedtest-go/package.nix
+++ b/pkgs/by-name/sp/speedtest-go/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "speedtest-go";
-  version = "1.7.10";
+  version = "1.7.11";
 
   src = fetchFromGitHub {
     owner = "showwin";
     repo = "speedtest-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w0gIyeoQP+MfA9Q2CD7+laABmSrJ9u836E+UIhJeWdk=";
+    hash = "sha256-ziJOnnbFWHBZ48pcV8DCU10RNKijgedlHUQFdaXg9Qs=";
   };
 
-  vendorHash = "sha256-2z241HQOckNFvQWkxfjVVmmdFW4XevQBLj8huxYAheg=";
+  vendorHash = "sha256-6oiMuMGDEGueAwlJiqPIok+wetvoHdLuR/lSrerBnYw=";
 
   excludedPackages = [ "example" ];
 
