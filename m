From: "Scott McKendry" <me@scottmckendry.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-identity-broker: 2.5.0 -> 2.5.2
Date: Sun, 22 Mar 2026 00:01:14 +0000
Message-ID: <502070.patch.8d30c82b29ed@nixpkgs.nixlore.dev>
In-Reply-To: <502070@nixpkgs.nixlore.dev>
References: <502070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502070/commits/8d30c82b29ed172b30c1a6902defe1828d9dc404
X-GitHub-Login: scottmckendry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-identity-broker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-identity-broker/package.nix b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
index 8d18feca9dac..bb050eb33941 100644
--- a/pkgs/by-name/mi/microsoft-identity-broker/package.nix
+++ b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
@@ -25,11 +25,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "microsoft-identity-broker";
-  version = "2.5.0";
+  version = "2.5.2";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/m/microsoft-identity-broker/microsoft-identity-broker_${version}-noble_amd64.deb";
-    hash = "sha256-zid9kjjz3mBfJFfiYUoqlIyQSsR041JN3Ib+JFSSEbE=";
+    hash = "sha256-t5XP85ar16Et3fIp+Ia5KlD9fYwzbxHlcUlliseVTIk=";
   };
 
   nativeBuildInputs = [
