From: "Kan-Ru Chen" <kanru@kanru.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine-mono: 10.0.0 -> 10.4.1
Date: Tue, 27 Oct 2026 13:29:31 +0000
Message-ID: <579654.patch.45e8bb5bb6da@nixpkgs.nixlore.dev>
In-Reply-To: <579654@nixpkgs.nixlore.dev>
References: <579654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579654/commits/45e8bb5bb6dad8bff14171af6aae9fbb2b4533dd
X-GitHub-Login: kanru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index 910e6678d680..a730c5c21979 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -123,9 +123,9 @@ rec {
 
     ## see http://wiki.winehq.org/Mono
     mono = fetchurl rec {
-      version = "10.0.0";
+      version = "10.4.1";
       url = "https://dl.winehq.org/wine/wine-mono/${version}/wine-mono-${version}-x86.msi";
-      hash = "sha256-26ynPl0J96OnwVetBCia+cpHw87XAS1GVEpgcEaQK4c=";
+      hash = "sha256-Bx9LKIfhyXoR15H/PWW+lCnu1t7EwnCIiL/VRro1jiM=";
     };
 
     patches = [
