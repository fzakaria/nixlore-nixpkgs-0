From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.beets: add staticdev as maintainer
Date: Fri, 17 Jul 2026 11:14:40 +0000
Message-ID: <542915.patch.a0350896a1c6@nixpkgs.nixlore.dev>
In-Reply-To: <542915@nixpkgs.nixlore.dev>
References: <542915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542915/commits/a0350896a1c6e8679cf95d036228ad8f33e3bbfe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
(cherry picked from commit 3b3e87112a3fe1eef7db2564f77928e096a5986d)
---
 pkgs/development/python-modules/beets/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index e0eb7ef3f293..ad080aa13a81 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -509,6 +509,7 @@ buildPythonPackage (finalAttrs: {
       doronbehar
       lovesegfault
       pjones
+      staticdev
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "beet";
