From: =?utf-8?q?Richard_Tich=C3=BD?= <richard@tichy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openttd-jgrpp: add artifycz as maintainer
Date: Tue, 12 May 2026 16:22:15 +0000
Message-ID: <519480.patch.8856f6fc2feb@nixpkgs.nixlore.dev>
In-Reply-To: <519480@nixpkgs.nixlore.dev>
References: <519480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519480/commits/8856f6fc2feb89eb81b37c161472e6a42371d3c0
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-jgrpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openttd-jgrpp/package.nix b/pkgs/by-name/op/openttd-jgrpp/package.nix
index 4d0794d4d7d9..e01ab32e77a7 100644
--- a/pkgs/by-name/op/openttd-jgrpp/package.nix
+++ b/pkgs/by-name/op/openttd-jgrpp/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchFromGitHub,
   openttd,
   zstd,
@@ -22,6 +23,7 @@ openttd.overrideAttrs (oldAttrs: rec {
     homepage = "https://github.com/JGRennison/OpenTTD-patches";
     changelog = "https://github.com/JGRennison/OpenTTD-patches/blob/jgrpp-${version}/jgrpp-changelog.md";
     mainProgram = "openttd";
+    maintainers = with lib.maintainers; [ artifycz ];
   };
 
 })
