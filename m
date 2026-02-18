From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] uutils-login: use workspace
Date: Wed, 18 Feb 2026 05:53:46 +0000
Message-ID: <491641.patch.a206d7f88d39@nixpkgs.nixlore.dev>
In-Reply-To: <491641@nixpkgs.nixlore.dev>
References: <491641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491641/commits/a206d7f88d3938d6258e1af4259559c6dd6bf5ce
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-login/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-login/package.nix b/pkgs/by-name/uu/uutils-login/package.nix
index e9f4b825d660..155af5b4d716 100644
--- a/pkgs/by-name/uu/uutils-login/package.nix
+++ b/pkgs/by-name/uu/uutils-login/package.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-iCS3n7nd5qVjTcMoTubQFl15ZY2cf0w91OBqtckNb44=";
 
+  cargoBuildFlags = [ "--workspace" ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
   };
