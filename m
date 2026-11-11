From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_26: 1.26.10 -> 1.26.11
Date: Wed, 11 Nov 2026 22:46:22 +0000
Message-ID: <586951.patch.417814e1e8ad@nixpkgs.nixlore.dev>
In-Reply-To: <586951@nixpkgs.nixlore.dev>
References: <586951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586951/commits/417814e1e8ada8ebcc0b94b7a69ad598d0d2d173
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://groups.google.com/g/golang-announce/c/iY8TY0wWgbM
changelog: https://go.dev/doc/devel/release#go1.26.minor
diff: https://github.com/golang/go/compare/go1.26.10...go1.26.11

Fixes: CVE-2026-97054, CVE-2026-97033, CVE-2026-97034, CVE-2026-97035,
CVE-2026-97036, CVE-2026-97036, CVE-2026-97038, CVE-2026-97039,
CVE-2026-97040, CVE-2026-97041, CVE-2026-97042, CVE-2026-97043

(cherry picked from commit 1ab25dfac051ff2311850917c50f2d89a3b47f4a)
---
 pkgs/development/compilers/go/1.26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 83f5010b9204..64feb9fdf3f7 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.26.10";
+  version = "1.26.11";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-/WPog7ovK/ypPBZGsx6+9j4rHk0rMXyXidl2po2B828=";
+    hash = "sha256-1EEBsP8n7SpMda1GwXucdDWSCeLrLKfJ32y0/baOGWk=";
   };
 
   strictDeps = true;
