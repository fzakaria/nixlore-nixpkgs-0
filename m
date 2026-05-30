From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sso-creds: 2.0.0 -> 2.1.0
Date: Sat, 30 May 2026 18:49:14 +0000
Message-ID: <526077.patch.6bc5c115e5fe@nixpkgs.nixlore.dev>
In-Reply-To: <526077@nixpkgs.nixlore.dev>
References: <526077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526077/commits/6bc5c115e5fe7723ac18f265afd5bd6314bcec91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sso-creds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sso-creds/package.nix b/pkgs/by-name/aw/aws-sso-creds/package.nix
index 5dacccc81c1b..20b727d212e9 100644
--- a/pkgs/by-name/aw/aws-sso-creds/package.nix
+++ b/pkgs/by-name/aw/aws-sso-creds/package.nix
@@ -7,15 +7,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aws-sso-creds";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "jaxxstorm";
     repo = "aws-sso-creds";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-QYE+HvvBEWPxopVP8QMqb4lNRyAtVDewuiWzja9XdM4=";
+    sha256 = "sha256-HFkPx/ptg/xXW2bbvZLSuuckj/SbuJQQcAbNfiTgTLM=";
   };
-  vendorHash = "sha256-2EDpyw7Mqhvc0i6+UjWfNlvndRYJDaezRkOy9PBeD1Y=";
+  vendorHash = "sha256-GiloBizb8ec7PgXbzQEOKjyJP5doFnQ2ALH3Y1+AKZw=";
 
   nativeBuildInputs = [ makeWrapper ];
 
