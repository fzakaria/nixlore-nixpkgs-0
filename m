From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sso-cli: 2.3.4 -> 2.4.1
Date: Tue, 10 Nov 2026 06:39:30 +0000
Message-ID: <585943.patch.0b297a99647d@nixpkgs.nixlore.dev>
In-Reply-To: <585943@nixpkgs.nixlore.dev>
References: <585943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585943/commits/0b297a99647d859e986e4403f245f0e247e01308
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sso-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sso-cli/package.nix b/pkgs/by-name/aw/aws-sso-cli/package.nix
index 826ecf8641b1..7ac959d737e9 100644
--- a/pkgs/by-name/aw/aws-sso-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sso-cli/package.nix
@@ -11,15 +11,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aws-sso-cli";
-  version = "2.3.4";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "synfinatic";
     repo = "aws-sso-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-q9O1EVMY9yM4uyfRVBfDUa9Sw0RziM1OhBOvP5PfnaM=";
+    hash = "sha256-7v6vKYnELwdjL7kwnSsqvyIMaiiIOMdH9HpcY9T1PrY=";
   };
-  vendorHash = "sha256-lpp3Fji/EChMukRpypN98h9c5iN5z2S9RyrghFpxLbk=";
+  vendorHash = "sha256-GjXakkr4B9ZCoxAEMBQKm8j4Bs7y6x5Ln9YEaiU6/OA=";
 
   nativeBuildInputs = [
     makeWrapper
