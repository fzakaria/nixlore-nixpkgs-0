From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobsf: set mainProgram
Date: Sun, 13 Sep 2026 09:10:05 +0000
Message-ID: <562832.patch.bcc8f2b8f775@nixpkgs.nixlore.dev>
In-Reply-To: <562832@nixpkgs.nixlore.dev>
References: <562832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562832/commits/bcc8f2b8f775e14d72bb08947f035f809aade9aa
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobsf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/mobsf/package.nix b/pkgs/by-name/mo/mobsf/package.nix
index fe1c985cc3d1..7ed9418c14d6 100644
--- a/pkgs/by-name/mo/mobsf/package.nix
+++ b/pkgs/by-name/mo/mobsf/package.nix
@@ -158,5 +158,6 @@ buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ felbinger ];
     platforms = lib.platforms.linux;
+    mainProgram = "mobsf";
   };
 })
