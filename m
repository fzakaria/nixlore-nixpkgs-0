From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnspec: 14.12.1 -> 14.14.0
Date: Tue, 24 Nov 2026 14:42:50 +0000
Message-ID: <592602.patch.49e28ebbfb2b@nixpkgs.nixlore.dev>
In-Reply-To: <592602@nixpkgs.nixlore.dev>
References: <592602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592602/commits/49e28ebbfb2b28c38c5cc2a33faba3ee09518296
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mondoohq/cnspec/compare/v14.12.1...v14.14.0

Changelog: https://github.com/mondoohq/cnspec/releases/tag/v14.14.0
---
 pkgs/by-name/cn/cnspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
index 5f3c19cf76d7..488f96fba5a5 100644
--- a/pkgs/by-name/cn/cnspec/package.nix
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -9,18 +9,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cnspec";
-  version = "14.12.1";
+  version = "14.14.0";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ckw0lXE4ou5y8HIXlFg6b981cIzcuAz6CQcBhZ27V+A=";
+    hash = "sha256-p3EwDqJm58DP31AuR8PSHn2uKJzlcLuh1MMzUi8maas=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-lk9Fc9m5VvVPM69iDaiTvUl50Z6HkkMoGsL3lWE/iuc=";
+  vendorHash = "sha256-wI0C1a0vaNRnaur/Kze7jtOWqRN4/ELsSovaDysDXqQ=";
 
   subPackages = [ "apps/cnspec" ];
 
