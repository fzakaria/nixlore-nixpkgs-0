From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svxlink: 26.05 -> 26.05.1
Date: Sun, 26 Jul 2026 16:00:55 +0000
Message-ID: <545994.patch.4b951970a1a7@nixpkgs.nixlore.dev>
In-Reply-To: <545994@nixpkgs.nixlore.dev>
References: <545994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545994/commits/4b951970a1a75fb5c750f4e3533b921dfb6c4fa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svxlink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svxlink/package.nix b/pkgs/by-name/sv/svxlink/package.nix
index e938e7b96889..4a18d7a4ac85 100644
--- a/pkgs/by-name/sv/svxlink/package.nix
+++ b/pkgs/by-name/sv/svxlink/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svxlink";
-  version = "26.05";
+  version = "26.05.1";
 
   src = fetchFromGitHub {
     owner = "sm0svx";
     repo = "svxlink";
     tag = finalAttrs.version;
-    hash = "sha256-Xo0r0tag4TrcPHdzO6cLkEZtDaMC5pNAc8dFVDPL/E0=";
+    hash = "sha256-qpIVMERl+mZIRf90CVSRitlqnZrXPXgFDLErFnejfNc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
