From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] ktactilefeedback: set __structuredAttrs
Date: Thu, 04 Jun 2026 22:19:46 +0000
Message-ID: <528151.patch.6fbd50d917e3@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151/commits/6fbd50d917e3ad5e6218b25469c3495a932fca5b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktactilefeedback/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kt/ktactilefeedback/package.nix b/pkgs/by-name/kt/ktactilefeedback/package.nix
index d31cf1eaf962..85b91997c0fa 100644
--- a/pkgs/by-name/kt/ktactilefeedback/package.nix
+++ b/pkgs/by-name/kt/ktactilefeedback/package.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ktactilefeedback";
   version = "0-unstable-2025-07-25";
   strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
