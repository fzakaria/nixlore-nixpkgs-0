From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkmate: 1.5.3 -> 1.7.0
Date: Tue, 24 Nov 2026 01:54:13 +0000
Message-ID: <592377.patch.b65e53e9d565@nixpkgs.nixlore.dev>
In-Reply-To: <592377@nixpkgs.nixlore.dev>
References: <592377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592377/commits/b65e53e9d56586b32eea360542ab2187d84988ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkmate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/checkmate/package.nix b/pkgs/by-name/ch/checkmate/package.nix
index 3e0724be0573..aead9d0d9ffa 100644
--- a/pkgs/by-name/ch/checkmate/package.nix
+++ b/pkgs/by-name/ch/checkmate/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "checkmate";
-  version = "1.5.3";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "adedayo";
     repo = "checkmate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-R4gzykT44AbcuU4lFbZuEjL9vUZpDtXZy4HNs48nlms=";
+    hash = "sha256-bRsZIaerjEFJ/hyaXiVLG9xIChA0+Qm5TrupVCagvl0=";
   };
 
-  vendorHash = "sha256-D2ifIakC/j6M5mqV/ZlgNSUBlfMnc21GjHWovbOkDfs=";
+  vendorHash = "sha256-bXybxXl0qxHGLNTWaGWkLH6l8yrt9a37NMQO5cC2tyc=";
 
   subPackages = [ "." ];
 
