From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] datadog-pup: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:16 +0000
Message-ID: <571730.patch.8a58a31a6eca@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/8a58a31a6ecaed0b706fa45fd1ad9428ff525082
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index b4eb9a5fcdf3..284ebe3fc420 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -13,7 +13,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.19.1";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "DataDog";
