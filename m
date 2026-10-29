From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostunnel: 1.11.4 -> 1.11.5
Date: Thu, 29 Oct 2026 08:53:50 +0000
Message-ID: <580429.patch.01e2e3712d17@nixpkgs.nixlore.dev>
In-Reply-To: <580429@nixpkgs.nixlore.dev>
References: <580429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580429/commits/01e2e3712d17994ee61315b263351ca2e9327465
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostunnel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 1799cec4773e..4ba21d359ce3 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "ghostunnel";
-  version = "1.11.4";
+  version = "1.11.5";
 
   src = fetchFromGitHub {
     owner = "ghostunnel";
     repo = "ghostunnel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ilfmFBvXDNQiynUOwI4+LUSsAnq7MvPv125rAdM+F8Y=";
+    hash = "sha256-nGnFuTZDCMAx4x0QPptYhv/UTO+opw97HIvaxqgQHPA=";
   };
 
-  vendorHash = "sha256-jFOxwk03FOX+nDkcU8CTj13+z6pl+A/VFf1wirGVY1w=";
+  vendorHash = null;
 
   deleteVendor = true;
 
