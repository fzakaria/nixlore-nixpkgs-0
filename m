From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.9.14 -> 0.4.9.15
Date: Wed, 28 Oct 2026 14:17:27 +0000
Message-ID: <580071.patch.7a93dcd97524@nixpkgs.nixlore.dev>
In-Reply-To: <580071@nixpkgs.nixlore.dev>
References: <580071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580071/commits/7a93dcd97524635a3a887532d45e2ed23ba7507a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.9.15/ReleaseNotes
diff: https://gitlab.torproject.org/tpo/core/tor/-/compare/tor-0.4.9.14...tor-0.4.9.15

(cherry picked from commit 43bcda33bbc2b987ea1ddad18522080a77395084)
---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index e9faabd70c09..c1b123efd170 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -46,11 +46,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tor";
-  version = "0.4.9.14";
+  version = "0.4.9.15";
 
   src = fetchurl {
     url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-GCRJrByP9DJ42ie2mwIEDhHQPQMn222RJuQZDsYjXko=";
+    hash = "sha256-GRH1shamgU7RQ6CLvP8cbcltLKO1Bd+aIYdggKkpY/M=";
   };
 
   outputs = [
