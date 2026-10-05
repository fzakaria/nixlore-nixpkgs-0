From: "2youg1" <L2youg1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sprawling: enable strict dependencies and structured attributes
Date: Mon, 05 Oct 2026 12:35:53 +0000
Message-ID: <570496.patch.f3f950dc7c00@nixpkgs.nixlore.dev>
In-Reply-To: <570496@nixpkgs.nixlore.dev>
References: <570496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570496/commits/f3f950dc7c00fc09813e508b163da5bee121bc1c
X-GitHub-Login: 2youg1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sprawling/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/sprawling/package.nix b/pkgs/by-name/sp/sprawling/package.nix
index 61a437bca9cb..1cee5258d246 100644
--- a/pkgs/by-name/sp/sprawling/package.nix
+++ b/pkgs/by-name/sp/sprawling/package.nix
@@ -17,6 +17,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ unzip ];
+  strictDeps = true;
+  __structuredAttrs = true;
   dontConfigure = true;
   dontBuild = true;
 
