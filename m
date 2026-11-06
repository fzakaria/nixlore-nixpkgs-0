From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contact: 1.7.2 -> 1.7.4
Date: Fri, 06 Nov 2026 10:12:40 +0000
Message-ID: <583961.patch.fd3e874b26d4@nixpkgs.nixlore.dev>
In-Reply-To: <583961@nixpkgs.nixlore.dev>
References: <583961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583961/commits/fd3e874b26d46cac1ac05b1ebb85441b9381d013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contact/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/contact/package.nix b/pkgs/by-name/co/contact/package.nix
index 581bf74e1b6f..558e93b182a6 100644
--- a/pkgs/by-name/co/contact/package.nix
+++ b/pkgs/by-name/co/contact/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "contact";
-  version = "1.7.2";
+  version = "1.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdxlocations";
     repo = "contact";
     tag = finalAttrs.version;
-    hash = "sha256-1kDdToOhMlrQZKZPx2jNslZFpOTdci1g0PGn9GNLe94=";
+    hash = "sha256-cN5sovLjmU06Z0TBXjDPgZ7EIqMCOBLTkaV++L0/mfU=";
   };
 
   dependencies = [ python3Packages.meshtastic ];
