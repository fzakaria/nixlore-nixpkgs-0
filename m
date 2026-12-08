From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tagparser: 12.5.3 -> 12.5.4
Date: Tue, 08 Dec 2026 21:25:52 +0000
Message-ID: <599578.patch.8b50b784d937@nixpkgs.nixlore.dev>
In-Reply-To: <599578@nixpkgs.nixlore.dev>
References: <599578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599578/commits/8b50b784d93705bd45382610935e7c7ed6e0bb04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tagparser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tagparser/package.nix b/pkgs/by-name/ta/tagparser/package.nix
index 1207a8c6d9df..f0b4b3c03aae 100644
--- a/pkgs/by-name/ta/tagparser/package.nix
+++ b/pkgs/by-name/ta/tagparser/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tagparser";
-  version = "12.5.3";
+  version = "12.5.4";
 
   src = fetchFromGitHub {
     owner = "Martchus";
     repo = "tagparser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lXtr+jWP0SUBIdLIpfFKxqh5jWV0N1N28elLFjB/JZU=";
+    hash = "sha256-cPh2mgqvctUCaSsJAbtEurZzmIc0/SX/OitPFQEn880=";
   };
 
   nativeBuildInputs = [ cmake ];
