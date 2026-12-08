From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: 4.1.4 -> 4.1.5
Date: Tue, 08 Dec 2026 16:00:37 +0000
Message-ID: <599431.patch.19417709561c@nixpkgs.nixlore.dev>
In-Reply-To: <599431@nixpkgs.nixlore.dev>
References: <599431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599431/commits/19417709561cd34086081d06f3a80570f69f940b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transmission_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
index 100ab7a2688b..4c060af6de1b 100644
--- a/pkgs/by-name/tr/transmission_4/package.nix
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -87,13 +87,13 @@ stdenv.mkDerivation (
   in
   {
     pname = "transmission";
-    version = "4.1.4";
+    version = "4.1.5";
 
     src = fetchFromGitHub {
       owner = "transmission";
       repo = "transmission";
       tag = finalAttrs.version;
-      hash = "sha256-gkb0Hl+ZVBhQCQSMapllRhoz4uK/lSv6o+Abpvxpyrs=";
+      hash = "sha256-DyRR1UFCGYBfuA/TCTh79m/hylfQLTmDM1j04chCQR0=";
       fetchSubmodules = true;
     };
 
