From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpulsar: 4.1.0 -> 4.2.0
Date: Sun, 14 Jun 2026 13:59:45 +0000
Message-ID: <531664.patch.06efad4c9862@nixpkgs.nixlore.dev>
In-Reply-To: <531664@nixpkgs.nixlore.dev>
References: <531664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531664/commits/06efad4c986232f8753df39f88b3ac7243a70239
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpulsar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpulsar/package.nix b/pkgs/by-name/li/libpulsar/package.nix
index 40426343b9aa..73a95a67b25e 100644
--- a/pkgs/by-name/li/libpulsar/package.nix
+++ b/pkgs/by-name/li/libpulsar/package.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpulsar";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "pulsar-client-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+gGddndiRot2kW7KGuKfWA85mh8e+9PetnEBQvfZB1I=";
+    hash = "sha256-iCmik8lyZ4S1VSsDWWLo6pjgCbjXKIriB2QG6DHFFtQ=";
   };
 
   nativeBuildInputs = [
