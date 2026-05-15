From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.ddns: 0.3.0 -> 0.4.0
Date: Fri, 15 May 2026 22:00:22 +0000
Message-ID: <520637.patch.4174b4344f68@nixpkgs.nixlore.dev>
In-Reply-To: <520637@nixpkgs.nixlore.dev>
References: <520637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520637/commits/4174b4344f6892c19d66e8cc68561c2a69b1604a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd4980ac52a12e44333cc096f135ea45e1aeb864)
---
 pkgs/by-name/oc/octodns/providers/ddns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/ddns/package.nix b/pkgs/by-name/oc/octodns/providers/ddns/package.nix
index 73fedba61b34..581546812cf8 100644
--- a/pkgs/by-name/oc/octodns/providers/ddns/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/ddns/package.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "octodns-ddns";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-ddns";
     tag = "v${version}";
-    hash = "sha256-aIXRlQeh8GpbqxvgTSngFGpQt01K61Z7sVdAgIs7bkM=";
+    hash = "sha256-mHcm2MlQUVju3+3aQ3DVaMvg5WmDUi5+4zgAEQP3kiA=";
   };
 
   build-system = [
