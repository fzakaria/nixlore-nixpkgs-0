From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sideband: remove obsolete `replace-fail`
Date: Wed, 22 Jul 2026 19:57:02 +0000
Message-ID: <544667.patch.48e9eca41f31@nixpkgs.nixlore.dev>
In-Reply-To: <544667@nixpkgs.nixlore.dev>
References: <544667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544667/commits/48e9eca41f314eba0d496662f5f3a71073ad9ba0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sideband/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
index 9cc4115a78f8..1019a28613a2 100644
--- a/pkgs/by-name/si/sideband/package.nix
+++ b/pkgs/by-name/si/sideband/package.nix
@@ -22,9 +22,6 @@ python313Packages.buildPythonApplication (finalAttrs: {
   # Reason: An owner of this repository has disabled the ability to open pull requests.
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail \
-        "lxst>=0.4.6" \
-        "lxst" \
       --replace-fail \
         '"kivymd")' \
         '"sbapp/kivymd")'
