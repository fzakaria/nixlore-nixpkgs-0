From: "Chris Portela" <chris@chrisportela.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openclaw: 2026.10.3 -> 2026.10.5
Date: Tue, 20 Oct 2026 22:26:29 +0000
Message-ID: <576574.patch.8db5f0f6e82c@nixpkgs.nixlore.dev>
In-Reply-To: <576574@nixpkgs.nixlore.dev>
References: <576574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576574/commits/8db5f0f6e82c4f92fadb2d92632467b954d6d757
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openclaw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 1d528aa553d8..874d79d79cb0 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -11,7 +11,7 @@
   versionCheckHook,
   rolldown,
   installShellFiles,
-  version ? "2026.10.3",
+  version ? "2026.10.5",
 }:
 let
   pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
@@ -24,10 +24,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "openclaw";
     repo = "openclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eNcTYmHZyPiVKOsqdafGBJ//XFQXfsS+2sRsIJ733/o=";
+    hash = "sha256-+Bqk2u4hDiyqK1upJ96tc6Zu5dDNjIl/yhKtMB1XUZw=";
   };
 
-  pnpmDepsHash = "sha256-BeFsc1+hvLA4ic+q4Bv4OZu4Py8efvzcRH8xmjHafUE=";
+  pnpmDepsHash = "sha256-wOuGt0xrVC5MUJ2xn4erfkkl20TsMqIsjuLAMOSMAes=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
