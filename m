From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intune-portal: 1.2503.10-noble -> 1.2508.17-noble
Date: Fri, 09 Jan 2026 10:22:05 +0000
Message-ID: <478352.patch.408f464edfd5@nixpkgs.nixlore.dev>
In-Reply-To: <478352@nixpkgs.nixlore.dev>
References: <478352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478352/commits/408f464edfd5e4ff6fef273606cf5c9ae8d6bda7
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated via the command:

    nix-shell maintainers/scripts/update.nix --argstr package intune-portal
---
 pkgs/by-name/in/intune-portal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index bccc6d76396f..52cd47569f68 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -30,11 +30,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intune-portal";
-  version = "1.2503.10-noble";
+  version = "1.2508.17-noble";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/i/intune-portal/intune-portal_${version}_amd64.deb";
-    hash = "sha256-NlJ8m7V1yLErOntprHs3EagPtwSzYWd7NBH0jc72+i4=";
+    hash = "sha256-UTP+Z6xsjr48deizuwVDb8GrpeeAf5RZwloXsZ7Um3E=";
   };
 
   nativeBuildInputs = [ dpkg ];
