From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silo: 2026-10-18T00-00-00Z -> 2026-10-26T00-00-00Z
Date: Sat, 31 Oct 2026 10:24:20 +0000
Message-ID: <581329.patch.303d4104efdf@nixpkgs.nixlore.dev>
In-Reply-To: <581329@nixpkgs.nixlore.dev>
References: <581329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581329/commits/303d4104efdf9c147d762b8ea48bad8e180e218f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
index e994afd09647..4cfa8ce18dc9 100644
--- a/pkgs/by-name/si/silo/package.nix
+++ b/pkgs/by-name/si/silo/package.nix
@@ -36,16 +36,16 @@ buildGo127Module (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "silo";
-  version = "2026-10-18T00-00-00Z";
+  version = "2026-10-26T00-00-00Z";
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "silo";
     tag = "RELEASE.${finalAttrs.version}";
-    hash = "sha256-u+3aAv85XWQNlPdPsO8F3WfZR0HCp9A1N1JjqH7lq3M=";
+    hash = "sha256-uIQEF5vufhCfxQNRwZrAplfek4i5PyryxCtxUEInfn4=";
   };
 
-  vendorHash = "sha256-BC7JHgRZZppbR8A+Uzr2WyuZXpjqYmXue4TDL0DLkfk=";
+  vendorHash = "sha256-JUVVSCqVQnX6Ud4YjokZMLA/btiPBK/CxCmZHSr+5vA=";
 
   subPackages = [ "." ];
 
