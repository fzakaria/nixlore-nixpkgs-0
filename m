From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dogtail: add phanirithvij to maintainers
Date: Fri, 27 Mar 2026 11:11:36 +0000
Message-ID: <504020.patch.b05a70d3f64b@nixpkgs.nixlore.dev>
In-Reply-To: <504020@nixpkgs.nixlore.dev>
References: <504020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504020/commits/b05a70d3f64b91d1c615970a0d884f0464c2dea1
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/dogtail/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index 4a5afb870f68..fce3135eb89e 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -94,7 +94,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://gitlab.com/dogtail/dogtail";
     license = lib.licenses.gpl2Plus;
     mainProgram = "dogtail-headless";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ phanirithvij ];
     platforms = lib.platforms.linux;
   };
 })
