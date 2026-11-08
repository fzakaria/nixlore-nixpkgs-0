From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.32.2 -> 3.33.0
Date: Sun, 08 Nov 2026 09:07:48 +0000
Message-ID: <584874.patch.cdccfcd4dc1f@nixpkgs.nixlore.dev>
In-Reply-To: <584874@nixpkgs.nixlore.dev>
References: <584874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584874/commits/cdccfcd4dc1f2c6223940b274484707dfd73ae3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/FreeRDP/FreeRDP/releases/tag/3.33.0
* diff: https://github.com/FreeRDP/FreeRDP/compare/3.32.2...3.33.0

Resolves: NixOS/nixpkgs#582701
Resolves: NixOS/nixpkgs#583724
Resolves: NixOS/nixpkgs#583063
(cherry picked from commit 7804d6f9cc6ac13f7c5bfc5ee60e03e2e3f9119f)
---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 863d2a14ec69..f52cdde1d356 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -70,13 +70,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.32.2";
+  version = "3.33.0";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     tag = finalAttrs.version;
-    hash = "sha256-qLZLD0t/mwxcwdigRZ7I1L7ZhDplW5RNUH6R+x+Os7Y=";
+    hash = "sha256-jp4Q4M4rtHp/3ISMx8jAMxB35Dsp2wxTHRcyPu8JnSU=";
   };
 
   postPatch = ''
