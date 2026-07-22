From: "slashformotion" <slashformotion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: 0-unstable-2026-01-09 -> 0-unstable-2026-07-23
Date: Wed, 22 Jul 2026 12:13:26 +0000
Message-ID: <544525.patch.841d05a8f690@nixpkgs.nixlore.dev>
In-Reply-To: <544525@nixpkgs.nixlore.dev>
References: <544525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544525/commits/841d05a8f6906d05a77c3f6a80c088f8a9cedee0
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gokrazy does not provide releases, this commit update the package
to the latest git commit on main.
---
 pkgs/by-name/go/gokrazy/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index 992b59988e56..b1bc9c02e9bb 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -4,19 +4,18 @@
   fetchFromGitHub,
   installShellFiles,
 }:
-
 buildGoModule (finalAttrs: {
   pname = "gokrazy";
-  version = "0-unstable-2026-01-09";
+  version = "0-unstable-2026-07-23";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "8ed49b4fafc72841e5a087362d719eb8a648db9b";
-    hash = "sha256-VxRX94vmzVGt4KwC+0T/I8XCKdmftoDTLeYMISLsHoA=";
+    rev = "3fe400c13246e09469afca86df37cdc6fe7c3ee9";
+    hash = "sha256-+wLO374SJu4Sk7GKwJkg6UOxWmJ1ApIfLt3Hw89/dXU=";
   };
 
-  vendorHash = "sha256-Khvk7Q0HVyhCg4jMvjVQdSXHRq2uuv2wHszcDTTV3qk=";
+  vendorHash = "sha256-+9i4dlxcxXw0WpeuHhnxli2qhB6IWOc4babuJXIO4wA=";
 
   ldflags = [
     "-s"
@@ -36,7 +35,7 @@ buildGoModule (finalAttrs: {
   '';
 
   meta = {
-    description = "Turn your Go program(s) into an appliance running on the Raspberry Pi 3, Pi 4, Pi Zero 2 W, or amd64 PCs";
+    description = "Turn your Go program(s) into an appliance running on the Raspberry Pi 3, Pi 4, Pi 5, Pi Zero 2 W, or amd64 PCs";
     homepage = "https://github.com/gokrazy/gokrazy";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ shayne ];
