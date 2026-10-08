From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] proton-authenticator: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:02 +0000
Message-ID: <571730.patch.7514dddb79be@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/7514dddb79bea4ac81fc76b27212fcf83e0e8588
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-authenticator/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
index 88b69429af53..7e3875447c0e 100644
--- a/pkgs/by-name/pr/proton-authenticator/package.nix
+++ b/pkgs/by-name/pr/proton-authenticator/package.nix
@@ -29,7 +29,6 @@ let
 
 in
 rustPlatform.buildRustPackage (finalAttrs: {
-  strictDeps = true;
   __structuredAttrs = true;
 
   inherit pname version src;
