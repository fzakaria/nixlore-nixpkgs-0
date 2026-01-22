From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libidn2: set pname and version
Date: Thu, 22 Jan 2026 07:24:14 +0000
Message-ID: <482577.patch.acfa89714e15@nixpkgs.nixlore.dev>
In-Reply-To: <482577@nixpkgs.nixlore.dev>
References: <482577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482577/commits/acfa89714e15da16092856866779800d3b675c39
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libidn2/no-bootstrap-reference.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
index 7c01fddb75bd..ff8c47915067 100644
--- a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
+++ b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
@@ -18,7 +18,7 @@ runCommandLocal "${libidn2.pname}-${libidn2.version}"
     passthru = {
       inherit (libidn2) out info devdoc; # no need to touch these store paths
     };
-    inherit (libidn2) meta;
+    inherit (libidn2) meta pname version;
   }
   ''
     cp -r '${libidn2.bin}' "$bin"
