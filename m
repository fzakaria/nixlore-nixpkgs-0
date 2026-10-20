From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mockery_2: 2.53.7 -> 2.53.8
Date: Tue, 20 Oct 2026 14:12:31 +0000
Message-ID: <576424.patch.a405ff2870db@nixpkgs.nixlore.dev>
In-Reply-To: <576424@nixpkgs.nixlore.dev>
References: <576424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576424/commits/a405ff2870dbe3bad125f7b9a1d53e3e6f0c1a4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mockery_2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery_2/package.nix b/pkgs/by-name/go/go-mockery_2/package.nix
index 9e475253a3c8..01cf7991d71c 100644
--- a/pkgs/by-name/go/go-mockery_2/package.nix
+++ b/pkgs/by-name/go/go-mockery_2/package.nix
@@ -14,17 +14,17 @@ buildGo127Module (finalAttrs: {
   pname = "go-mockery_2";
   # supported upstream until 2029-12-31
   # https://vektra.github.io/mockery/latest/v3/#v2-support-lifecycle
-  version = "2.53.7";
+  version = "2.53.8";
 
   src = fetchFromGitHub {
     owner = "vektra";
     repo = "mockery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fPFtPerdgb+7DiRPJUcH/O2jQzyU24D0XlrLlHNneMc=";
+    hash = "sha256-l8aRTjRvDX871gw1PoapWCZNRhbeDVEJS6heWXmKFew=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-D3vTsd5FaEQ7/AuKG2Q54nE+Di05ZHHpiqyyStZCFNU=";
+  vendorHash = "sha256-8YhkbAh8rHdNzvyiT1rScjOnyAcE5/hgcibCOEm7Cvo=";
 
   ldflags = [
     "-s"
