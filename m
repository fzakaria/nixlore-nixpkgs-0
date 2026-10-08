From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] opensrc: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:52 +0000
Message-ID: <571730.patch.795538aff9ff@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/795538aff9fffd9d2ba937d59b54201ad056665a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensrc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/opensrc/package.nix b/pkgs/by-name/op/opensrc/package.nix
index 25a598e5cccf..525f2ba36036 100644
--- a/pkgs/by-name/op/opensrc/package.nix
+++ b/pkgs/by-name/op/opensrc/package.nix
@@ -10,7 +10,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "opensrc";
   version = "0.7.3";
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
