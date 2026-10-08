From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] anyrun-provider: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:36:54 +0000
Message-ID: <571730.patch.b3c925dbd60e@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/b3c925dbd60ef78964c3f1707e9b88facef6f027
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyrun-provider/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/anyrun-provider/package.nix b/pkgs/by-name/an/anyrun-provider/package.nix
index bb63dbda06b1..795e6d140d64 100644
--- a/pkgs/by-name/an/anyrun-provider/package.nix
+++ b/pkgs/by-name/an/anyrun-provider/package.nix
@@ -18,7 +18,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-xd1FnYsIjWuAYGfqTdRhzje3ALis5VaHIKeImlAjVVI=";
 
-  strictDeps = true;
   enableParallelBuilding = true;
   doCheck = true;
 
