From: "Scott McKendry" <me@scottmckendry.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intune-portal: 1.2503.10-noble -> 1.2603.31-noble
Date: Sat, 21 Mar 2026 23:44:20 +0000
Message-ID: <502066.patch.7a760adbf23c@nixpkgs.nixlore.dev>
In-Reply-To: <502066@nixpkgs.nixlore.dev>
References: <502066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502066/commits/7a760adbf23cdf4402a376e155eb259967f58b36
X-GitHub-Login: scottmckendry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intune-portal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index c3bce48295b4..72d0b7b4aedd 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -30,11 +30,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intune-portal";
-  version = "1.2503.10-noble";
+  version = "1.2603.31-noble";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/i/intune-portal/intune-portal_${version}_amd64.deb";
-    hash = "sha256-NlJ8m7V1yLErOntprHs3EagPtwSzYWd7NBH0jc72+i4=";
+    hash = "sha256-0braaXnRa04CUQdJx0ZFwe5qfjsJNzTtGqaKQV5Z6Yw=";
   };
 
   nativeBuildInputs = [ dpkg ];
