From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carapace-bridge: 1.7.0 -> 1.8.2
Date: Sun, 25 Oct 2026 12:53:23 +0000
Message-ID: <578790.patch.a23e6bd7e912@nixpkgs.nixlore.dev>
In-Reply-To: <578790@nixpkgs.nixlore.dev>
References: <578790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578790/commits/a23e6bd7e91272fa29df73db6a5efa9f63883a74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carapace-bridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/carapace-bridge/package.nix b/pkgs/by-name/ca/carapace-bridge/package.nix
index 8ca7c3ceffc6..ab5d5c57a0d0 100644
--- a/pkgs/by-name/ca/carapace-bridge/package.nix
+++ b/pkgs/by-name/ca/carapace-bridge/package.nix
@@ -8,19 +8,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "carapace-bridge";
-  version = "1.7.0";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "carapace-sh";
     repo = "carapace-bridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ulJtmbBPZ85zHLRbZO8np5d+5wfWPNaN5ltZBTctXMU=";
+    hash = "sha256-S1TZz1i3EXQpcvqfQlhWhJgDgwRPZ5GuwkCNiwScGls=";
   };
 
   # buildGoModule tries to run `go mod vendor` instead of `go work vendor` on
   # the workspace if proxyVendor is off
   proxyVendor = true;
-  vendorHash = "sha256-3U+43Mh8jYzfrLBbzoxARAF8Q/7ZZeNfRBpBiBGH1oc=";
+  vendorHash = "sha256-sXJMHF+hwIN6UDdKO2Cs0x/P4iCNYnwNwqZSADdQohQ=";
 
   postPatch = ''
     substituteInPlace cmd/carapace-bridge/main.go \
