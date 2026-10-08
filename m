From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/48] dms-greeter: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:10 +0000
Message-ID: <571819.patch.ba5e99d0b4bb@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/ba5e99d0b4bbcddcfacc75a4117bcb01ed49d725
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dms-greeter/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
index 5417d2586906..3e51e2a995a4 100644
--- a/pkgs/by-name/dm/dms-greeter/package.nix
+++ b/pkgs/by-name/dm/dms-greeter/package.nix
@@ -11,7 +11,6 @@ buildGoModule (finalAttrs: {
   version = "1.6.2";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "AvengeMedia";
