From: "Kevin Silmore" <ksil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-guest-oslogin: 20250821.00 -> 20260214.00
Date: Sat, 14 Feb 2026 21:54:51 +0000
Message-ID: <490517.patch.ccb46ede6e67@nixpkgs.nixlore.dev>
In-Reply-To: <490517@nixpkgs.nixlore.dev>
References: <490517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490517/commits/ccb46ede6e67c425bb8c9d72c3f6fcba0732717a
X-GitHub-Login: ksil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped guest-oslogin

Update pkgs/by-name/go/google-guest-oslogin/package.nix

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/by-name/go/google-guest-oslogin/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-guest-oslogin/package.nix b/pkgs/by-name/go/google-guest-oslogin/package.nix
index b2b9d1c9009b..c7098352f8f0 100644
--- a/pkgs/by-name/go/google-guest-oslogin/package.nix
+++ b/pkgs/by-name/go/google-guest-oslogin/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "google-guest-oslogin";
-  version = "20250821.00";
+  version = "20260214.00";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "guest-oslogin";
     rev = finalAttrs.version;
-    sha256 = "sha256-dvLr3rOzHs5gRbllxqmnkLlHUFYv9Hm2vz6AkwZoZy4=";
+    hash = "sha256-xMelRZ3OGQwZLOC03TjpUcXWqsViVWffIZcSVLz58S4=";
   };
 
   postPatch = ''
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     "MANDIR=$(out)/share/man"
     "SYSTEMDDIR=$(out)/etc/systemd/system"
     "PRESETDIR=$(out)/etc/systemd/system-preset"
+    "GOOGLEUSERSDIR=$(out)/google-users.d" # A readme is installed to this directory
   ];
 
   postInstall = ''
