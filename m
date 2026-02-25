From: "Artem Timofeev" <39891735+atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cato-client: 5.5.0.2620 -> 5.6.0.4138
Date: Wed, 25 Feb 2026 17:32:05 +0000
Message-ID: <494095.patch.399b130c91f4@nixpkgs.nixlore.dev>
In-Reply-To: <494095@nixpkgs.nixlore.dev>
References: <494095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494095/commits/399b130c91f418913077822b917f52bb009690e9
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cato-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cato-client/package.nix b/pkgs/by-name/ca/cato-client/package.nix
index e8a3398bb8c6..37b387b3901d 100644
--- a/pkgs/by-name/ca/cato-client/package.nix
+++ b/pkgs/by-name/ca/cato-client/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "cato-client";
-  version = "5.5.0.2620";
+  version = "5.6.0.4138";
 
   src = fetchurl {
     url = "https://clients.catonetworks.com/linux/${version}/cato-client-install.deb";
-    sha256 = "sha256-V1BhgLOHP/pGlwvjVFdNslKupjHBVSTDVIRtZ6amwbk=";
+    sha256 = "sha256-NMhLlyQckFEvCJ1sPZ9sTa5MhT1EahnNU2Hkr+jonNg=";
   };
 
   passthru.updateScript = writeScript "update-cato-client" ''
