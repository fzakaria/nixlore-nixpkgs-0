From: "Kevin Pita" <gitkevin@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ignite-cli: 28.11.0 -> 29.8.0
Date: Thu, 26 Feb 2026 08:57:27 +0000
Message-ID: <494295.patch.2e03cd6071f9@nixpkgs.nixlore.dev>
In-Reply-To: <494295@nixpkgs.nixlore.dev>
References: <494295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494295/commits/2e03cd6071f972ff66ef2bcaa2030f0ba683a2bf
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/ignite-cli/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ig/ignite-cli/package.nix b/pkgs/by-name/ig/ignite-cli/package.nix
index 00b153575207..20f37fff0cbe 100644
--- a/pkgs/by-name/ig/ignite-cli/package.nix
+++ b/pkgs/by-name/ig/ignite-cli/package.nix
@@ -9,16 +9,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "ignite-cli";
-  version = "28.11.0";
+  version = "29.8.0";
 
   src = fetchFromGitHub {
     repo = "cli";
     owner = "ignite";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-guhUvTyUy4YXn0+vtTpIehS731B0Htv9jai6yQ6gRP0=";
+    hash = "sha256-joY88Tum3xeRLqeQ1OMJWS2Hzud3Qt9Oic4k7dEpo7o=";
   };
 
-  vendorHash = "sha256-qbHmF+aE/rF0cm4QARVWOUBogBvfdlCUNaCdFRywt1I=";
+  vendorHash = "sha256-6UjeiTpRKcKX9vcNr0Qt8cw4tUkg7fsEL5cXSQWTlBM=";
+
+  subPackages = [
+    "ignite/cmd/ignite"
+  ];
 
   nativeBuildInputs = [ makeWrapper ];
 
