From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n-nodes-evolution-api: 1.0.4 -> @1.0.2
Date: Sun, 08 Mar 2026 00:42:42 +0000
Message-ID: <497754.patch.c070e0211bd0@nixpkgs.nixlore.dev>
In-Reply-To: <497754@nixpkgs.nixlore.dev>
References: <497754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497754/commits/c070e0211bd01d81193ced9bc421589eb9650079
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n-nodes-evolution-api/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/n8/n8n-nodes-evolution-api/package.nix b/pkgs/by-name/n8/n8n-nodes-evolution-api/package.nix
index 06360a9a03f4..69117a85c3f6 100644
--- a/pkgs/by-name/n8/n8n-nodes-evolution-api/package.nix
+++ b/pkgs/by-name/n8/n8n-nodes-evolution-api/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n-nodes-evolution-api";
-  version = "1.0.4";
+  version = "@1.0.2";
 
   src = fetchFromGitHub {
     owner = "oriondesign2015";
