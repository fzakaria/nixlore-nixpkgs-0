From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augustus-go: 0.14.57 -> 0.14.68
Date: Mon, 07 Dec 2026 22:52:36 +0000
Message-ID: <598988.patch.edeaa144b641@nixpkgs.nixlore.dev>
In-Reply-To: <598988@nixpkgs.nixlore.dev>
References: <598988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598988/commits/edeaa144b64116e3e20fc0b1fdc9f4f693df6576
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/augustus-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/augustus-go/package.nix b/pkgs/by-name/au/augustus-go/package.nix
index 5a668a83164f..ec3176ab950c 100644
--- a/pkgs/by-name/au/augustus-go/package.nix
+++ b/pkgs/by-name/au/augustus-go/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "augustus-go";
-  version = "0.14.57";
+  version = "0.14.68";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "augustus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8U1j2sw+CVibYJwE8w9cI3P7x5YCWwpdIrDI3Hskxko=";
+    hash = "sha256-Ms+jyV9KwBavCLjHFg/3167QKBlrXFWXoZBU6/VJrzs=";
   };
 
-  vendorHash = "sha256-kbNNUx8WBe61WtnTMmKmGmAI/DUOIh+ZfMYNN4D4aHU=";
+  vendorHash = "sha256-51h+WNPJMo4GNIhrObGZ51IevENPLW/ukx1Sw7ikGH8=";
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
