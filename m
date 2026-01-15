From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enpass-cli: 1.6.5 -> 1.7.0
Date: Thu, 15 Jan 2026 19:01:12 +0000
Message-ID: <480450.patch.e46704866969@nixpkgs.nixlore.dev>
In-Reply-To: <480450@nixpkgs.nixlore.dev>
References: <480450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480450/commits/e467048669698cec3e9b9b2e83389cfb1276f175
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enpass-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/enpass-cli/package.nix b/pkgs/by-name/en/enpass-cli/package.nix
index 4b973979fff9..275044e85ca4 100644
--- a/pkgs/by-name/en/enpass-cli/package.nix
+++ b/pkgs/by-name/en/enpass-cli/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "enpass-cli";
-  version = "1.6.5";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "HazCod";
     repo = "enpass-cli";
     tag = "v${version}";
-    hash = "sha256-13AhK0qDDANEgicggy1Sdlmo5b0Vlf2sEDzJerhUvG8=";
+    hash = "sha256-SloFiV+tmdjiHjeS/SsDMLZ9gjNB/EOmgexMXpu253I=";
   };
 
-  vendorHash = "sha256-7K7gdMjJ4cfv6xmuI73U+oW9JlmdN6wGg8vMcD/YThQ=";
+  vendorHash = "sha256-S02hHPA7WSAMLELhfD+2cmsbhxsCiXdPbikU/GGubPc=";
 
   nativeBuildInputs = [
     pkg-config
