From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authenticode-check-hook: add license
Date: Fri, 11 Sep 2026 03:36:53 +0000
Message-ID: <562116.patch.583dda34e09d@nixpkgs.nixlore.dev>
In-Reply-To: <562116@nixpkgs.nixlore.dev>
References: <562116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562116/commits/583dda34e09d16967976edb6f15efc680f2d9922
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authenticodeCheckHook/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/authenticodeCheckHook/package.nix b/pkgs/by-name/au/authenticodeCheckHook/package.nix
index caf2a3ba2fad..d1f2e3231a0d 100644
--- a/pkgs/by-name/au/authenticodeCheckHook/package.nix
+++ b/pkgs/by-name/au/authenticodeCheckHook/package.nix
@@ -15,5 +15,6 @@ makeSetupHook {
     description = "Setup hook for verifying Authenticode signatures";
     inherit (pesign.meta) platforms;
     teams = [ lib.teams.boot-security ];
+    license = lib.licenses.mit;
   };
 } ./setup-hook.bash
