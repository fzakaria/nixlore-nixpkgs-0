From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egctl: 1.9.3 -> 1.9.4
Date: Thu, 19 Nov 2026 09:43:56 +0000
Message-ID: <590308.patch.5298592553f7@nixpkgs.nixlore.dev>
In-Reply-To: <590308@nixpkgs.nixlore.dev>
References: <590308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590308/commits/5298592553f75c837b1f6b2b82da27f686ec7dbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/egctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/eg/egctl/package.nix b/pkgs/by-name/eg/egctl/package.nix
index a1f0e3549823..478e4158c99a 100644
--- a/pkgs/by-name/eg/egctl/package.nix
+++ b/pkgs/by-name/eg/egctl/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "egctl";
-  version = "1.9.3";
+  version = "1.9.4";
 
   src = fetchFromGitHub {
     owner = "envoyproxy";
     repo = "gateway";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vrY6HNKEIQnPjOVr6YmtLNRxSgaA83zdTWLxFIaTUeg=";
+    hash = "sha256-Jk5qwwpibYRLnRHnae6jyDWzKQhcUMMNRSdyTRRYKUE=";
   };
 
-  vendorHash = "sha256-IyoXfm8jHHZj1HPf1yIaEcoyHm/6SCwO0PyCjFvQBaY=";
+  vendorHash = "sha256-Hbb8w1HRrehUFkz8UKrNs3x9ZcBwGc9frnENj1VxmrM=";
   # Fix case-insensitive conflicts producing platform-dependent checksums
   # https://github.com/microsoft/go-mssqldb/issues/234
   proxyVendor = true;
