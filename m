From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduvpn-client: 4.7.2 -> 4.7.3
Date: Fri, 06 Nov 2026 09:54:46 +0000
Message-ID: <583954.patch.9e59e0d24ac5@nixpkgs.nixlore.dev>
In-Reply-To: <583954@nixpkgs.nixlore.dev>
References: <583954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583954/commits/9e59e0d24ac5ef6b35ee45471dcba19d978ad685
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduvpn-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index e3cd672383fe..d0a389bce64c 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "eduvpn-client";
-  version = "4.7.2";
+  version = "4.7.3";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "eduVPN";
     repo = "linux-app";
     tag = finalAttrs.version;
-    hash = "sha256-vJZ2C4z5qB5wWwl9LPyaDj60Lne1jcbLml/4Q5tTC/o=";
+    hash = "sha256-bYIN05vhQKTSEXBxTam5pCjyHQZEQE5b+Q++L0H4e5w=";
   };
 
   nativeBuildInputs = [
