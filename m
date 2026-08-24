From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mssqlhound: remove duplicate checkPhase
Date: Mon, 24 Aug 2026 00:37:04 +0000
Message-ID: <555908.patch.c5f645c44676@nixpkgs.nixlore.dev>
In-Reply-To: <555908@nixpkgs.nixlore.dev>
References: <555908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555908/commits/c5f645c446769f0dc5613eaffd7ce344b6a5a7f9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ms/mssqlhound/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ms/mssqlhound/package.nix b/pkgs/by-name/ms/mssqlhound/package.nix
index 83bd5bba6bf5..d23f158da56b 100644
--- a/pkgs/by-name/ms/mssqlhound/package.nix
+++ b/pkgs/by-name/ms/mssqlhound/package.nix
@@ -22,10 +22,6 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  checkPhase = ''
-    go test ./...
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   passthru.updateScript = nix-update-script { };
