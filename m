From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rekor-server: 1.6.1 -> 1.6.5
Date: Thu, 26 Nov 2026 10:33:30 +0000
Message-ID: <593544.patch.612c9fe5db44@nixpkgs.nixlore.dev>
In-Reply-To: <593544@nixpkgs.nixlore.dev>
References: <593544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593544/commits/612c9fe5db440367ec76d8d92b106c2b2bd11c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rekor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/rekor/default.nix b/pkgs/tools/security/rekor/default.nix
index 2ed71fd0c5aa..c86dd48ee080 100644
--- a/pkgs/tools/security/rekor/default.nix
+++ b/pkgs/tools/security/rekor/default.nix
@@ -15,13 +15,13 @@ let
     }:
     buildGoModule rec {
       inherit pname;
-      version = "1.6.1";
+      version = "1.6.5";
 
       src = fetchFromGitHub {
         owner = "sigstore";
         repo = "rekor";
         rev = "v${version}";
-        hash = "sha256-mQzd4tlOsb535wqzrwOQDNnkqn9MuvwXz3PnSmSl17s=";
+        hash = "sha256-yoS0lLT/Fy0Qwy8kDRZemrSNqUteEuraBKkB0rUCeNM=";
         # populate values that require us to use git. By doing this in postFetch we
         # can delete .git afterwards and maintain better reproducibility of the src.
         leaveDotGit = true;
@@ -34,7 +34,7 @@ let
         '';
       };
 
-      vendorHash = "sha256-T0ZFLhI57uQvkN0+UjKTxO/uLyWRgBW2f9KcxA/zZDY=";
+      vendorHash = "sha256-ZOHOk9kccsvhGXWaH4FEt8y0MpbxI/aqGXSdyai+qzw=";
 
       nativeBuildInputs = [ installShellFiles ];
 
