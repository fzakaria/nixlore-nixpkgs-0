From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsvpn: 0.1.5 -> 1.0.0
Date: Mon, 23 Nov 2026 15:44:40 +0000
Message-ID: <592163.patch.3bb73d725edf@nixpkgs.nixlore.dev>
In-Reply-To: <592163@nixpkgs.nixlore.dev>
References: <592163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592163/commits/3bb73d725edf388c64335158f233d910059d93d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsvpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dsvpn/package.nix b/pkgs/by-name/ds/dsvpn/package.nix
index 497d4a1c8360..d36c65acdcd2 100644
--- a/pkgs/by-name/ds/dsvpn/package.nix
+++ b/pkgs/by-name/ds/dsvpn/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dsvpn";
-  version = "0.1.5";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "dsvpn";
     tag = finalAttrs.version;
-    hash = "sha256-hO1UVyAGZXqSaEJsCo/SQZkvvbfU6FCuOJWhLJ2CGhg=";
+    hash = "sha256-o0/m8RrokXp0wjcRjGEOEKmArolrlHODi5+xW/d8HIo=";
   };
 
   installPhase = ''
