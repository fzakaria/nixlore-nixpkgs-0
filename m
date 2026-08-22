From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcap_ng: 0.9.3 -> 0.9.5
Date: Sat, 22 Aug 2026 15:19:32 +0000
Message-ID: <555423.patch.564a0338efd2@nixpkgs.nixlore.dev>
In-Reply-To: <555423@nixpkgs.nixlore.dev>
References: <555423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555423/commits/564a0338efd2895fb6341a0faf1a86681f5e4e23
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stevegrubb/libcap-ng/compare/v0.9.3...v0.9.5

Changelog: https://people.redhat.com/sgrubb/libcap-ng/ChangeLog
---
 pkgs/by-name/li/libcap_ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index e0935f44c6dc..cecde38e244f 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcap-ng";
-  version = "0.9.3";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "stevegrubb";
     repo = "libcap-ng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-anuPOBWp4Hlpo+m6kYlSd2v7H3P7LQ9brZdq1lo7Po4=";
+    hash = "sha256-HYVbPoFSlkmNuL5EsEQVAekE4fwidgL+biTBBS1BdPM=";
   };
 
   # NEWS needs to exist or else the build fails
