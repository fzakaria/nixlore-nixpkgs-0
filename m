From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.12 -> 8.1.18
Date: Tue, 08 Dec 2026 11:46:59 +0000
Message-ID: <599205.patch.52417052e8f2@nixpkgs.nixlore.dev>
In-Reply-To: <599205@nixpkgs.nixlore.dev>
References: <599205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599205/commits/52417052e8f23ab7816b04d1a56a180fe53ea6ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 88ac401a3231..24c3fecf8caf 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.12";
+  version = "8.1.18";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-636vusxtFtxwPewAw9TLl3LMW1CZDY/eFCxhNeWsYTI=";
+    hash = "sha256-tJIN9I/qp3fmArPXpUT+ByvM1dP4X5kVJZ88310rrE0=";
   };
 
   vendorHash = "sha256-WUbMD30d1CU1KWFey8dIG0K/lO4TCObiuDJowITRwk8=";
