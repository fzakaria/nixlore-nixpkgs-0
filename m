From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aks-mcp-server: 0.0.20 -> 0.0.22
Date: Fri, 06 Nov 2026 21:59:48 +0000
Message-ID: <584176.patch.79cfa44905d8@nixpkgs.nixlore.dev>
In-Reply-To: <584176@nixpkgs.nixlore.dev>
References: <584176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584176/commits/79cfa44905d88f96a7e35d47fa755313ec75edb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/aks-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
index 6e9bbf3904dc..1293414954ca 100644
--- a/pkgs/by-name/ak/aks-mcp-server/package.nix
+++ b/pkgs/by-name/ak/aks-mcp-server/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "aks-mcp-server";
-  version = "0.0.20";
+  version = "0.0.22";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "aks-mcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K0BVDH0HT4kQBGMpVDtLihDCPlpcVpdGEF7f5DY8SvQ=";
+    hash = "sha256-E3DZSF18HrgZWj3sCv9pfD+kA2nNVWVfzZhI4U5DTJo=";
   };
 
-  vendorHash = "sha256-EdDiLibw3OXtTmAaD6PIi6xiW7+x8TUeAezdjpu8IjY=";
+  vendorHash = "sha256-7Cicyr0Za9QxN7LZfDdzUzqfnJs+XRmaKkxO4ubU0Co=";
 
   subPackages = [ "cmd/aks-mcp" ];
 
