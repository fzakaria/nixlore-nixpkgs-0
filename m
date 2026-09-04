From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thonny: add yvnth as maintainer
Date: Fri, 04 Sep 2026 12:59:16 +0000
Message-ID: <559879.patch.5bd106225876@nixpkgs.nixlore.dev>
In-Reply-To: <559879@nixpkgs.nixlore.dev>
References: <559879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559879/commits/5bd106225876ee74f4d4ad28fd39e242e39a1e20
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thonny/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
index 3c18eb9f0847..76dc34cf8f66 100644
--- a/pkgs/by-name/th/thonny/package.nix
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -84,6 +84,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     '';
     homepage = "https://www.thonny.org/";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yvnth ];
     platforms = lib.platforms.unix;
     mainProgram = "thonny";
   };
