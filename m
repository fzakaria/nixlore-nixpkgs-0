From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iana-etc: 20250505 -> 20251215
Date: Sun, 30 Nov 2025 20:54:53 +0000
Message-ID: <466658.patch.61adaf24047c@nixpkgs.nixlore.dev>
In-Reply-To: <466658@nixpkgs.nixlore.dev>
References: <466658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466658/commits/61adaf24047cbc1a415dd97c799c09ce34311a8f
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iana-etc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ia/iana-etc/package.nix b/pkgs/by-name/ia/iana-etc/package.nix
index 2576cfd9792f..3a034d98c0e5 100644
--- a/pkgs/by-name/ia/iana-etc/package.nix
+++ b/pkgs/by-name/ia/iana-etc/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "iana-etc";
-  version = "20250505";
+  version = "20251215";
 
   src = fetchzip {
     url = "https://github.com/Mic92/iana-etc/releases/download/${version}/iana-etc-${version}.tar.gz";
-    sha256 = "sha256-p+VTQMtuhMu64bPK86dRMA7qpk8PtlgI+/vAuiyljXw=";
+    sha256 = "sha256-BUGhVHvWSdFJdqaoPasLt87lTUFVF2B7X7sfigwrJss=";
   };
 
   installPhase = ''
