From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitex: 0.2.6 -> 0.2.7
Date: Wed, 15 Apr 2026 10:33:33 +0000
Message-ID: <510252.patch.f0f0ca576fdc@nixpkgs.nixlore.dev>
In-Reply-To: <510252@nixpkgs.nixlore.dev>
References: <510252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510252/commits/f0f0ca576fdc97a2036a657430874af2b33b2f83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mitex/package.nix b/pkgs/by-name/mi/mitex/package.nix
index 8a2b426405b8..f00f6119cdd0 100644
--- a/pkgs/by-name/mi/mitex/package.nix
+++ b/pkgs/by-name/mi/mitex/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mitex";
-  version = "0.2.6";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
     owner = "mitex-rs";
     repo = "mitex";
     tag = finalAttrs.version;
-    hash = "sha256-ec/vocq+gU3zbFU2zNTLuHWmte9t8riYlgpS8BzxJBE=";
+    hash = "sha256-LoGgRiIQQEKvyYIVjvEjg7OuzDl5hmPsrnunDMPfPLI=";
   };
 
-  cargoHash = "sha256-AKQrIehctDlG06R21Ia14IC7Yj2/mq/VKPOyIdDBS2g=";
+  cargoHash = "sha256-Y/RCUAPohQ7lKPUM07zXM/2/RQpqUmF7cr19GUVVk4Y=";
 
   nativeBuildInputs = [ typst ];
 
