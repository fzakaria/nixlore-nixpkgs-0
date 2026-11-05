From: "Andrey" <popovnx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: add libsecret to FHS env
Date: Thu, 05 Nov 2026 22:08:27 +0000
Message-ID: <583799.patch.af84326a7b11@nixpkgs.nixlore.dev>
In-Reply-To: <583799@nixpkgs.nixlore.dev>
References: <583799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583799/commits/af84326a7b116a5447d90afb4995b74525a64c67
X-GitHub-Login: PopovNx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 32b6b4157dd6..5bd347d582d7 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -89,6 +89,7 @@ selectKernel {
         [
           icu
           libappindicator
+          libsecret
         ]
         ++ appimageTools.defaultFhsEnvArgs.multiPkgs pkgs;
       runScript = "${src}/bin/jetbrains-toolbox --update-failed";
