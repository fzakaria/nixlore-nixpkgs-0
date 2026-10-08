From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] jolt-tui: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:35 +0000
Message-ID: <571730.patch.9a33d6a2da87@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/9a33d6a2da871c26ad6c0a1613a2266c1128b8a4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt-tui/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/jo/jolt-tui/package.nix b/pkgs/by-name/jo/jolt-tui/package.nix
index 3202e8d4ba1e..847cb058ee83 100644
--- a/pkgs/by-name/jo/jolt-tui/package.nix
+++ b/pkgs/by-name/jo/jolt-tui/package.nix
@@ -9,7 +9,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jolt-tui";
   version = "1.2.0";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
