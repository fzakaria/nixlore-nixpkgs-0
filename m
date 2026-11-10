From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mockery: 3.9.0 -> 3.9.1
Date: Tue, 10 Nov 2026 02:28:04 +0000
Message-ID: <585872.patch.f724554d9cb8@nixpkgs.nixlore.dev>
In-Reply-To: <585872@nixpkgs.nixlore.dev>
References: <585872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585872/commits/f724554d9cb8b3bf4e6cad596c90126fe5cb356a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mockery/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index b6d8265aa083..5d501a7b6d26 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -12,13 +12,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "go-mockery";
-  version = "3.9.0";
+  version = "3.9.1";
 
   src = fetchFromGitHub {
     owner = "vektra";
     repo = "mockery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fLsq9gGghIXsOlLum1u3x3i4dUizE3K3LBFspBowE9Y=";
+    hash = "sha256-ARxAe7e0UJWaOgYo65pPNB7a1m1n6CpTLk0I+g2Zfz4=";
   };
 
   proxyVendor = true;
