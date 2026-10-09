From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alerta{-server}: add eljamm as maintainer
Date: Fri, 09 Oct 2026 07:41:20 +0000
Message-ID: <572038.patch.31715f66e275@nixpkgs.nixlore.dev>
In-Reply-To: <572038@nixpkgs.nixlore.dev>
References: <572038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572038/commits/31715f66e2752dea212f4accec3bf982d485fc17
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alerta-server/package.nix | 2 +-
 pkgs/by-name/al/alerta/package.nix        | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alerta-server/package.nix b/pkgs/by-name/al/alerta-server/package.nix
index 63f8e1b60320..d57eb6c89a3f 100644
--- a/pkgs/by-name/al/alerta-server/package.nix
+++ b/pkgs/by-name/al/alerta-server/package.nix
@@ -54,6 +54,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     mainProgram = "alertad";
     changelog = "https://github.com/alerta/alerta/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ eljamm ];
   };
 })
diff --git a/pkgs/by-name/al/alerta/package.nix b/pkgs/by-name/al/alerta/package.nix
index 89a72f19a0e2..614e86eed3f1 100644
--- a/pkgs/by-name/al/alerta/package.nix
+++ b/pkgs/by-name/al/alerta/package.nix
@@ -41,5 +41,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Monitoring System command-line interface";
     mainProgram = "alerta";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ eljamm ];
   };
 })
