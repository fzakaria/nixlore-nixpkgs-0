From: "iWisp360" <iwisp360@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eden: 0.1.1 => 0.2.0-rc1
Date: Sun, 22 Feb 2026 18:48:00 +0000
Message-ID: <493094.patch.7f234a2996fd@nixpkgs.nixlore.dev>
In-Reply-To: <493094@nixpkgs.nixlore.dev>
References: <493094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493094/commits/7f234a2996fd76b7de19d22775eed3f6325c040a
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eden/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 03a9d3ed524e..7804881736b6 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -90,7 +90,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eden";
-  version = "0.1.1";
+  version = "0.2.0-rc1";
 
   src = fetchFromGitea {
     domain = "git.eden-emu.dev";
