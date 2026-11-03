From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex-relay: 0.5.8 -> 0.6.0
Date: Tue, 03 Nov 2026 05:04:13 +0000
Message-ID: <582551.patch.656216121245@nixpkgs.nixlore.dev>
In-Reply-To: <582551@nixpkgs.nixlore.dev>
References: <582551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582551/commits/656216121245185b8b4fc2732afd84ad9a7ef284
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex-relay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codex-relay/package.nix b/pkgs/by-name/co/codex-relay/package.nix
index efe09322e6df..a6581e340e49 100644
--- a/pkgs/by-name/co/codex-relay/package.nix
+++ b/pkgs/by-name/co/codex-relay/package.nix
@@ -7,17 +7,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex-relay";
-  version = "0.5.8";
+  version = "0.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MetaFARS";
     repo = "codex-relay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cdBzuurqJGT4EzgZbq4deXZKiJoOjCg+S1efnpk0/wU=";
+    hash = "sha256-YuaguJJD9icqRegt7L2b0xLGjFavtM8sv4F2UxPdPJE=";
   };
 
-  cargoHash = "sha256-ak4yEKEf94NPvOlcoT97/X53sKu6+euwfWfbs52Tef0=";
+  cargoHash = "sha256-9yB1HgNN5/F5SoJYK0trF+U13uYsKPwTrGDaQS8DjrU=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
