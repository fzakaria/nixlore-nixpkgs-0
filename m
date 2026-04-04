From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshm: 1.10.0 -> 1.11.0
Date: Sat, 04 Apr 2026 14:14:55 +0000
Message-ID: <506638.patch.af162f612dc5@nixpkgs.nixlore.dev>
In-Reply-To: <506638@nixpkgs.nixlore.dev>
References: <506638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506638/commits/af162f612dc5004ef548d7e0542de6fdf592d865
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Gu1llaum-3/sshm/compare/v1.10.0...v1.11.0

Changelog: https://github.com/Gu1llaum-3/sshm/releases/tag/v1.11.0
---
 pkgs/by-name/ss/sshm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sshm/package.nix b/pkgs/by-name/ss/sshm/package.nix
index a2c9da5b053d..d62414c86a2c 100644
--- a/pkgs/by-name/ss/sshm/package.nix
+++ b/pkgs/by-name/ss/sshm/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sshm";
-  version = "1.10.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "Gu1llaum-3";
     repo = "sshm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tDaRRZXj0XJ8XpCxs2b6Bm3qvfcE8t9CfR3mxuOrPDM=";
+    hash = "sha256-eqObVdyfGAD+kiIvRZZOHPVtFzYnGztVn2odsE+voLI=";
   };
 
   vendorHash = "sha256-aU/+bxcETs/Jq5FVAdiioyuc1AufvWeiqFQ7uo1cK1k=";
