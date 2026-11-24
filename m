From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipsw: 3.1.745 -> 3.1.758
Date: Tue, 24 Nov 2026 03:23:02 +0000
Message-ID: <592405.patch.58c7767f9642@nixpkgs.nixlore.dev>
In-Reply-To: <592405@nixpkgs.nixlore.dev>
References: <592405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592405/commits/58c7767f9642f2a4405f5402f0f454d4b5f64411
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipsw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipsw/package.nix b/pkgs/by-name/ip/ipsw/package.nix
index 1db1db39a9bc..242a8c519d2b 100644
--- a/pkgs/by-name/ip/ipsw/package.nix
+++ b/pkgs/by-name/ip/ipsw/package.nix
@@ -6,21 +6,21 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "3.1.745";
+  version = "3.1.758";
   pname = "ipsw";
 
   src = fetchFromGitHub {
     owner = "blacktop";
     repo = "ipsw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YnljQqH2qhHCT4ucVkBK/JhnAhu9jK177AC+1vlCggg=";
+    hash = "sha256-z6dHuv7BgQeGDgV4YBhLfS/0ARMBmSCvxj2y90wSqiI=";
   };
 
   # Files behind the `sandbox` build tag import the closed-source pkg/sandbox,
   # which is not in the repository. `go mod vendor` resolves the imports of
   # every build tag and fails; `go mod download` does not.
   proxyVendor = true;
-  vendorHash = "sha256-iCf0QFon23Hb7aB6flOj/XQ0u/a0sWXZvzRFArf1wi8=";
+  vendorHash = "sha256-vPOqMnaavcpvJ7Qg5OYa63jXRsrrJQYg26V7MaTAvl0=";
 
   ldflags = [
     "-s"
