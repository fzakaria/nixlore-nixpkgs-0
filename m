From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghdl: 6.0.0 -> 6.1.0
Date: Sat, 28 Nov 2026 19:32:26 +0000
Message-ID: <594686.patch.482c740e9975@nixpkgs.nixlore.dev>
In-Reply-To: <594686@nixpkgs.nixlore.dev>
References: <594686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594686/commits/482c740e99758fd30c39b437c5ce5e2ee87a4a8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghdl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghdl/package.nix b/pkgs/by-name/gh/ghdl/package.nix
index b56327e67e8b..e5bc23bfe4b3 100644
--- a/pkgs/by-name/gh/ghdl/package.nix
+++ b/pkgs/by-name/gh/ghdl/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ghdl-${backend}";
-  version = "6.0.0";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "ghdl";
     repo = "ghdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q5lAWMa1SFjoIJTdWlHSbS4Cg5RYWiej8F05Xrz9ArY=";
+    hash = "sha256-B9uh9offcL/EIDdXok597DtomO1HemvoazA7KRDIheg=";
   };
 
   strictDeps = true;
