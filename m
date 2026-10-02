From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carapace-bridge: 1.6.4 -> 1.7.0
Date: Fri, 02 Oct 2026 10:48:34 +0000
Message-ID: <569395.patch.4716172b5677@nixpkgs.nixlore.dev>
In-Reply-To: <569395@nixpkgs.nixlore.dev>
References: <569395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569395/commits/4716172b56770b03e3832a5a94b4080c9ebae03c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carapace-bridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/carapace-bridge/package.nix b/pkgs/by-name/ca/carapace-bridge/package.nix
index 5df890f2e04a..8ca7c3ceffc6 100644
--- a/pkgs/by-name/ca/carapace-bridge/package.nix
+++ b/pkgs/by-name/ca/carapace-bridge/package.nix
@@ -8,19 +8,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "carapace-bridge";
-  version = "1.6.4";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "carapace-sh";
     repo = "carapace-bridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ynxraHtqj0C/AUlRtX3vQRHm0hfnirNAfeYcf+jTHA4=";
+    hash = "sha256-ulJtmbBPZ85zHLRbZO8np5d+5wfWPNaN5ltZBTctXMU=";
   };
 
   # buildGoModule tries to run `go mod vendor` instead of `go work vendor` on
   # the workspace if proxyVendor is off
   proxyVendor = true;
-  vendorHash = "sha256-+xAR51kWnMlJrhC5c3yN0qZEBcmmcAqiUlvEFgNStuM=";
+  vendorHash = "sha256-3U+43Mh8jYzfrLBbzoxARAF8Q/7ZZeNfRBpBiBGH1oc=";
 
   postPatch = ''
     substituteInPlace cmd/carapace-bridge/main.go \
