From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sc-controller_0: add iedame to maintainers
Date: Sun, 29 Nov 2026 12:11:53 +0000
Message-ID: <595005.patch.f4d3e743bc47@nixpkgs.nixlore.dev>
In-Reply-To: <595005@nixpkgs.nixlore.dev>
References: <595005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595005/commits/f4d3e743bc4703409835a72d81660a7d749452bf
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sc/sc-controller_0/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/sc-controller_0/package.nix b/pkgs/by-name/sc/sc-controller_0/package.nix
index 6d940e5691b5..2bcdb4572edd 100644
--- a/pkgs/by-name/sc/sc-controller_0/package.nix
+++ b/pkgs/by-name/sc/sc-controller_0/package.nix
@@ -108,6 +108,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      iedame
       rnhmjoj
     ];
   };
