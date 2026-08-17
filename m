From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] octodns: 1.21.1 -> 1.22.0
Date: Mon, 17 Aug 2026 03:09:31 +0000
Message-ID: <553509.patch.d8a6af1015f6@nixpkgs.nixlore.dev>
In-Reply-To: <553509@nixpkgs.nixlore.dev>
References: <553509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553509/commits/d8a6af1015f6b541bc4ab8ec10d59090155de84f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/package.nix b/pkgs/by-name/oc/octodns/package.nix
index 85ad351daf0b..c6ca033cc1dd 100644
--- a/pkgs/by-name/oc/octodns/package.nix
+++ b/pkgs/by-name/oc/octodns/package.nix
@@ -20,14 +20,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "octodns";
-  version = "1.21.1";
+  version = "1.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V4C7KlRK+PejwnUyodRKlscfesJj4SCqr6JZyiDZqXU=";
+    hash = "sha256-50GxzNlYijwg+XOiXOMBpf7W2NCoiDIk7SVEig9EaXY=";
   };
 
   build-system = with python3Packages; [
