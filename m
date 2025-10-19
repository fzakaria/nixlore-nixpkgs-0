From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cerca: 0-unstable-2025-05-21 -> 0.3.3
Date: Sun, 19 Oct 2025 01:07:59 +0000
Message-ID: <453387.patch.3f1bdf0771e0@nixpkgs.nixlore.dev>
In-Reply-To: <453387@nixpkgs.nixlore.dev>
References: <453387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453387/commits/3f1bdf0771e005e321e517f405b05171730053ac
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cerca/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ce/cerca/package.nix b/pkgs/by-name/ce/cerca/package.nix
index 32a2c23da6ad..fc138db3f33d 100644
--- a/pkgs/by-name/ce/cerca/package.nix
+++ b/pkgs/by-name/ce/cerca/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-buildGoModule {
+buildGoModule rec {
   pname = "cerca";
-  version = "0-unstable-2025-05-21";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "cblgh";
     repo = "cerca";
-    rev = "722c38d96160ccf69dd7a8122b62660102b64a59";
-    hash = "sha256-M5INnik/TIzH0Afi8/6/PnhwsAhd+kFaDHejfsmuhn0=";
+    tag = "v${version}";
+    hash = "sha256-y+TVjtu/5rugY74mIFznHjEUxUmhrmQhdMpSomqLEWw=";
   };
 
-  vendorHash = "sha256-yfsI0nKfzyzmtbS9bSHRaD2pEgxN6gOKAA/FRDxJx40=";
+  vendorHash = "sha256-iIZMYIwIgnFvraowh2k8MUTl7L4zhgcm+UojlimpCTk=";
 
   ldflags = [
     "-s"
