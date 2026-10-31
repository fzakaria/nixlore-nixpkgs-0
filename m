From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] soapyuhd: 0.4.1-unstable-2026-09-25 -> 0.4.2
Date: Sat, 31 Oct 2026 12:31:49 +0000
Message-ID: <581390.patch.266f2e86387e@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/266f2e86387e3fd9b59b66cbeff2acb2c1d58f72
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyuhd/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/soapyuhd/package.nix b/pkgs/by-name/so/soapyuhd/package.nix
index 35fd4d5e49f5..a9af9b3a7ad6 100644
--- a/pkgs/by-name/so/soapyuhd/package.nix
+++ b/pkgs/by-name/so/soapyuhd/package.nix
@@ -11,14 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapyuhd";
-  version = "0.4.1-unstable-2026-09-25";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyUHD";
-    # includes get_stream_info() overrides needed for UHD >= 4.11
-    rev = "c695089c9d139f90465d2025d8dcb2ef26fa00f0";
-    hash = "sha256-uGPCmjSHI8dx4//tacuHLNPwDImoacvcKHplYyNpLao=";
+    tag = "soapy-uhd-${finalAttrs.version}";
+    hash = "sha256-keIZysr40LAscSKyfbSFQ4+t9oiPjwS4RbXr8Mgb2cc=";
   };
 
   strictDeps = true;
