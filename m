From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goobook: fix build by relaxing `simplejson` dep
Date: Tue, 13 Oct 2026 20:21:35 +0000
Message-ID: <573752.patch.c2ad933d2115@nixpkgs.nixlore.dev>
In-Reply-To: <573752@nixpkgs.nixlore.dev>
References: <573752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573752/commits/c2ad933d21155e37a7de2786562684683f618299
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goobook/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/goobook/package.nix b/pkgs/by-name/go/goobook/package.nix
index 626a142b2e52..005e8ab3285a 100644
--- a/pkgs/by-name/go/goobook/package.nix
+++ b/pkgs/by-name/go/goobook/package.nix
@@ -31,6 +31,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "google-api-python-client"
     "pyxdg"
     "setuptools"
+    "simplejson"
   ];
 
   dependencies = with python3Packages; [
