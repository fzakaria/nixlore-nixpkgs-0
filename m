From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amass: 5.1.1 -> 5.1.2
Date: Sun, 25 Oct 2026 10:17:45 +0000
Message-ID: <578736.patch.19c083db1774@nixpkgs.nixlore.dev>
In-Reply-To: <578736@nixpkgs.nixlore.dev>
References: <578736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578736/commits/19c083db1774f07869999b004c5a4e1f8e0bcfc2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/owasp-amass/amass/releases/tag/v5.1.2
---
 pkgs/by-name/am/amass/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/am/amass/package.nix b/pkgs/by-name/am/amass/package.nix
index e6bd8dc65538..de9dba63bf06 100644
--- a/pkgs/by-name/am/amass/package.nix
+++ b/pkgs/by-name/am/amass/package.nix
@@ -1,13 +1,14 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   pkg-config,
   libpostalWithData,
 }:
-buildGoModule (finalAttrs: {
+
+buildGo127Module (finalAttrs: {
   pname = "amass";
-  version = "5.1.1";
+  version = "5.1.2";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libpostalWithData ];
@@ -16,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "owasp-amass";
     repo = "Amass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d4zy64W5cIseOVAaekN5Q4I5WuLz+M/cP7FXQ3CQ+mk=";
+    hash = "sha256-mcn2toApgVm9zYN/bw14fW7j0b3wJG54jm4cTEpuOmY=";
   };
 
-  vendorHash = "sha256-3MpE61ixMps4IRIZkqjzG225zk4fsERkssoNoItUXbQ=";
+  vendorHash = "sha256-5gRMV65BmDepQyKSY78XHkxOybVav7MlRzqX7gSoi4A=";
 
   # https://github.com/owasp-amass/amass/issues/640
   doCheck = false;
