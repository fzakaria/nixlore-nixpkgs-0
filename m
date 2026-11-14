From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex-relay: 0.6.0 -> 0.6.1
Date: Sat, 14 Nov 2026 23:16:45 +0000
Message-ID: <588391.patch.60222d846a5d@nixpkgs.nixlore.dev>
In-Reply-To: <588391@nixpkgs.nixlore.dev>
References: <588391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588391/commits/60222d846a5d928914a7be3751d327ef596e7fd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex-relay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codex-relay/package.nix b/pkgs/by-name/co/codex-relay/package.nix
index a6581e340e49..abb20170e138 100644
--- a/pkgs/by-name/co/codex-relay/package.nix
+++ b/pkgs/by-name/co/codex-relay/package.nix
@@ -7,17 +7,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex-relay";
-  version = "0.6.0";
+  version = "0.6.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MetaFARS";
     repo = "codex-relay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YuaguJJD9icqRegt7L2b0xLGjFavtM8sv4F2UxPdPJE=";
+    hash = "sha256-6V3SU3KBApNBCf9p4mnkiW29CvF5FIk1VRdXJk9ipGQ=";
   };
 
-  cargoHash = "sha256-9yB1HgNN5/F5SoJYK0trF+U13uYsKPwTrGDaQS8DjrU=";
+  cargoHash = "sha256-3c9jWgUpfvdpUB6XV2jHFk/TbWVI51mbnR9J+3QI8IQ=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
