From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goa: 3.30.0 -> 3.32.0
Date: Wed, 16 Sep 2026 14:30:58 +0000
Message-ID: <563927.patch.3187b831c0ca@nixpkgs.nixlore.dev>
In-Reply-To: <563927@nixpkgs.nixlore.dev>
References: <563927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563927/commits/3187b831c0ca7268522abe441f3ae6d8ddd7d926
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goa/package.nix b/pkgs/by-name/go/goa/package.nix
index 083b593b842d..8cb576a257e6 100644
--- a/pkgs/by-name/go/goa/package.nix
+++ b/pkgs/by-name/go/goa/package.nix
@@ -6,15 +6,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "goa";
-  version = "3.30.0";
+  version = "3.32.0";
 
   src = fetchFromGitHub {
     owner = "goadesign";
     repo = "goa";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ppozf4SwN1JvZrTueRl3T/lY8Duo3Ja3VSoD7uzUgiA=";
+    hash = "sha256-W6JV1aHGFm9cwhN/MvTKwu0N8jK17VMAtj6tuWi4oXY=";
   };
-  vendorHash = "sha256-dXrDMFS76q7l//lOiSkA7G1nlELo/WV9mvXEHMsQAb0=";
+  vendorHash = "sha256-KvZkHI6Qx6nPCUqQUy89IE/u3ivXbSdlJ5tLXm/XSes=";
 
   subPackages = [ "cmd/goa" ];
 
