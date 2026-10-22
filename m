From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cato-client: 5.7.0.5525 -> 5.8.1.7658
Date: Thu, 22 Oct 2026 08:33:38 +0000
Message-ID: <577235.patch.f2489b25fc16@nixpkgs.nixlore.dev>
In-Reply-To: <577235@nixpkgs.nixlore.dev>
References: <577235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577235/commits/f2489b25fc16f8f5abd6fa827b70be05ea472260
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cato-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cato-client/package.nix b/pkgs/by-name/ca/cato-client/package.nix
index 7e5cf671d3f5..0f2dc5d9da82 100644
--- a/pkgs/by-name/ca/cato-client/package.nix
+++ b/pkgs/by-name/ca/cato-client/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "cato-client";
-  version = "5.7.0.5525";
+  version = "5.8.1.7658";
 
   src = fetchurl {
     url = "https://clients.catonetworks.com/linux/${version}/cato-client-install.deb";
-    sha256 = "sha256-UDIDddVk7UXiOoZGTz1757x66DmOSOGqMielSQ5W5z0=";
+    sha256 = "sha256-arlNbxXIPhoJTz/Xlj9UFQCRQgB6j8RKnXzKCoH+1JI=";
   };
 
   passthru.updateScript = writeScript "update-cato-client" ''
