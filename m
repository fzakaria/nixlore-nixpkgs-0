From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lstk: 1.5.1 -> 2.0.0
Date: Tue, 08 Dec 2026 14:38:34 +0000
Message-ID: <599362.patch.f7ef23369760@nixpkgs.nixlore.dev>
In-Reply-To: <599362@nixpkgs.nixlore.dev>
References: <599362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599362/commits/f7ef233697608a32b7916f976f5c059ea87bf15c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lstk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lstk/package.nix b/pkgs/by-name/ls/lstk/package.nix
index 6bc1565cc7d8..5eddb46c7c48 100644
--- a/pkgs/by-name/ls/lstk/package.nix
+++ b/pkgs/by-name/ls/lstk/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lstk";
-  version = "1.5.1";
+  version = "2.0.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "localstack";
     repo = "lstk";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-m166lKp0KWlYM7uhOSFMkrZGNjHgnxpD8vcnXtF+5co=";
+    sha256 = "sha256-1obHs1OdLPMa6kamg/oeFZIkt3nOXShk99v+pD6Hp9I=";
   };
 
-  vendorHash = "sha256-ZifHWWdtoTjFXblHsSonSGZxzY9ZHUplwOPDRWf9QY4=";
+  vendorHash = "sha256-oY9HjUhGiS9CKGt808Q8SIKiiT9EGNBswa4nH2os7K8=";
 
   excludedPackages = "test/integration";
 
