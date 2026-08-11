From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: add Djabx as a maintainer
Date: Tue, 11 Aug 2026 08:25:56 +0000
Message-ID: <551400.patch.56b1a2b03978@nixpkgs.nixlore.dev>
In-Reply-To: <551400@nixpkgs.nixlore.dev>
References: <551400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551400/commits/56b1a2b039780772ccb8354376958f60d410fc62
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-sdk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
index 6e20f2bacb13..4f33bcad4ae5 100644
--- a/pkgs/by-name/go/google-cloud-sdk/package.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/package.nix
@@ -233,6 +233,7 @@ stdenv.mkDerivation rec {
       stephenmw
       zimbatm
       ryan4yin
+      Djabx
     ];
     platforms = builtins.attrNames data.googleCloudSdkPkgs;
     mainProgram = "gcloud";
