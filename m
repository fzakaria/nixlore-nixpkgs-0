From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vl-convert-python: remove maintainer
Date: Wed, 18 Feb 2026 00:12:05 +0000
Message-ID: <491556.patch.542c43be5d90@nixpkgs.nixlore.dev>
In-Reply-To: <491556@nixpkgs.nixlore.dev>
References: <491556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491556/commits/542c43be5d908fd122829b0b9ed1f41707cac8cd
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has started using LLMs for development, and I do not want to
support this, which includes maintaining this package.
---
 pkgs/development/python-modules/vl-convert-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vl-convert-python/default.nix b/pkgs/development/python-modules/vl-convert-python/default.nix
index 48245b2a670c..3b9b13413fc4 100644
--- a/pkgs/development/python-modules/vl-convert-python/default.nix
+++ b/pkgs/development/python-modules/vl-convert-python/default.nix
@@ -55,6 +55,6 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     homepage = "https://github.com/vega/vl-convert";
     changelog = "https://github.com/vega/vl-convert/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ antonmosich ];
+    maintainers = [ ];
   };
 }
