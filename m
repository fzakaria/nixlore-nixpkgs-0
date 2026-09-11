From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authenticode-check-hook: add license
Date: Fri, 11 Sep 2026 02:04:14 +0000
Message-ID: <562079.patch.4a384354e93f@nixpkgs.nixlore.dev>
In-Reply-To: <562079@nixpkgs.nixlore.dev>
References: <562079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562079/commits/4a384354e93f531722fab25927e37802f7dae32c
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
