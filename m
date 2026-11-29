From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sc-controller_0: disable automatic updates
Date: Sun, 29 Nov 2026 12:11:52 +0000
Message-ID: <595005.patch.d539ab77e3d6@nixpkgs.nixlore.dev>
In-Reply-To: <595005@nixpkgs.nixlore.dev>
References: <595005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595005/commits/d539ab77e3d6df3bdb49613cef57770372be7c4f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sc/sc-controller_0/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/sc-controller_0/package.nix b/pkgs/by-name/sc/sc-controller_0/package.nix
index bbdc47f65bf7..6d940e5691b5 100644
--- a/pkgs/by-name/sc/sc-controller_0/package.nix
+++ b/pkgs/by-name/sc/sc-controller_0/package.nix
@@ -24,6 +24,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.7.6";
   format = "setuptools";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "C0rn3j";
     repo = "sc-controller";
