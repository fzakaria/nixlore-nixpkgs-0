From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sif: 0-unstable-2026-02-08 -> 0-unstable-2026-02-13
Date: Fri, 13 Feb 2026 01:19:35 +0000
Message-ID: <489977.patch.6125993fe441@nixpkgs.nixlore.dev>
In-Reply-To: <489977@nixpkgs.nixlore.dev>
References: <489977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489977/commits/6125993fe441ceb3d030c2b180cde7eda9dfd38d
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sif/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
index 7d965821bfd6..f4393743b56b 100644
--- a/pkgs/by-name/si/sif/package.nix
+++ b/pkgs/by-name/si/sif/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "sif";
-  version = "0-unstable-2026-02-08";
+  version = "0-unstable-2026-02-13";
 
   src = fetchFromGitHub {
     owner = "vmfunc";
     repo = "sif";
-    rev = "af531850dc7fa37bcff2de4d88c4254776ba4afe";
-    hash = "sha256-hXFWqAAhkfTiiel5JKi0GOcY+Q1TLhJWZIJTaWlGthk=";
+    rev = "03bfe70cff2249cef6e52679aba3d411916a4dd1";
+    hash = "sha256-tIV9h5kaXq4CKDDexSxiDXcWD2l510qXt5BBxwFV8Nw=";
   };
 
-  vendorHash = "sha256-ztKXnOjZS/jMxsRjtF0rIZ3lKv4YjMdZd6oQFRuAtR4=";
+  vendorHash = "sha256-kbFNnPf8A4dtTnk/XBArgM6yOE2gbW6mXR5oevkQ6Ms=";
 
   subPackages = [ "cmd/sif" ];
 
