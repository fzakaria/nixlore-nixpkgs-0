From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wandio: 4.2.6-1 -> 4.2.7-1
Date: Thu, 18 Jun 2026 19:13:15 +0000
Message-ID: <533074.patch.e19bcf9a99a4@nixpkgs.nixlore.dev>
In-Reply-To: <533074@nixpkgs.nixlore.dev>
References: <533074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533074/commits/e19bcf9a99a437476bc1b38f248cee219a536d8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wandio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wandio/package.nix b/pkgs/by-name/wa/wandio/package.nix
index 5afdbba89243..9d872ff963f4 100644
--- a/pkgs/by-name/wa/wandio/package.nix
+++ b/pkgs/by-name/wa/wandio/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wandio";
-  version = "4.2.6-1";
+  version = "4.2.7-1";
 
   src = fetchFromGitHub {
     owner = "LibtraceTeam";
     repo = "wandio";
     tag = finalAttrs.version;
-    hash = "sha256-fYSAmuTgik8YeonHQc+GHRQ1lEuWxlE17npVsMpBlOE=";
+    hash = "sha256-2lsECBtbyTc+xlOeuOdEMZr/qdlWtPPaMCbJf+nGHWE=";
   };
 
   strictDeps = true;
