From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/48] vulnx: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:42 +0000
Message-ID: <571819.patch.99f91199c979@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/99f91199c979a4b0038315cfcb5f1768f675d1d2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulnx/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulnx/package.nix b/pkgs/by-name/vu/vulnx/package.nix
index 5389fa78b6ac..752533009c0e 100644
--- a/pkgs/by-name/vu/vulnx/package.nix
+++ b/pkgs/by-name/vu/vulnx/package.nix
@@ -25,8 +25,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-s" ];
 
-  strictDeps = true;
-
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   doInstallCheck = true;
