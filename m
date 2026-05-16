From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cm-rgb: mark as broken
Date: Sat, 16 May 2026 01:54:17 +0000
Message-ID: <520688.patch.03752b383e94@nixpkgs.nixlore.dev>
In-Reply-To: <520688@nixpkgs.nixlore.dev>
References: <520688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520688/commits/03752b383e94a50fdc141c5f0acc1fadfcdc7842
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cm-rgb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cm/cm-rgb/package.nix b/pkgs/by-name/cm/cm-rgb/package.nix
index 2333e32b0b8c..847e9ba2c018 100644
--- a/pkgs/by-name/cm/cm-rgb/package.nix
+++ b/pkgs/by-name/cm/cm-rgb/package.nix
@@ -55,5 +55,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = [ ];
+    broken = true;
   };
 }
