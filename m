From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.189.0 -> 1.189.1
Date: Wed, 02 Dec 2026 14:42:42 +0000
Message-ID: <596650.patch.20a70cfc3890@nixpkgs.nixlore.dev>
In-Reply-To: <596650@nixpkgs.nixlore.dev>
References: <596650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596650/commits/20a70cfc3890c285e99770489af6094351f5aa24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qovery-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qovery-cli/package.nix b/pkgs/by-name/qo/qovery-cli/package.nix
index c44d3b615576..8fe2673c3d52 100644
--- a/pkgs/by-name/qo/qovery-cli/package.nix
+++ b/pkgs/by-name/qo/qovery-cli/package.nix
@@ -10,16 +10,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "qovery-cli";
-  version = "1.189.0";
+  version = "1.189.1";
 
   src = fetchFromGitHub {
     owner = "Qovery";
     repo = "qovery-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4TCQX22N8jL3ts09TlNvGYlc5t6g1SfhiUXHZZJdPFs=";
+    hash = "sha256-q6YJBAP0TypGCzhspUD1J/id94kpCIXt+ZiypseNuNI=";
   };
 
-  vendorHash = "sha256-zGtY8a1BFJ7IMlARovl59A+lzxbqO+NGCz5aZR/N2Hs=";
+  vendorHash = "sha256-5rNs85K1lnvsYjvI2KsgYsw6Fxxe83sf/qX+HAVbDEA=";
 
   env.CGO_ENABLED = 0;
 
