From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] westonLite: 16.0.0 -> 16.0.2
Date: Mon, 26 Oct 2026 12:46:10 +0000
Message-ID: <579208.patch.90b619666a1a@nixpkgs.nixlore.dev>
In-Reply-To: <579208@nixpkgs.nixlore.dev>
References: <579208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579208/commits/90b619666a1af449b521ff7a280d5cf474a0bd28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weston/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
index 1a0bef5821f2..c554f19e2bb8 100644
--- a/pkgs/by-name/we/weston/package.nix
+++ b/pkgs/by-name/we/weston/package.nix
@@ -53,14 +53,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "weston";
-  version = "16.0.0";
+  version = "16.0.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "wayland";
     repo = "weston";
     rev = finalAttrs.version;
-    hash = "sha256-0TBVyqnfd7GMGPAzbYOmDZgv4gF5kxiqaA8+A0+sEqU=";
+    hash = "sha256-6PPicEjiZCaVZmtJAuZInJGjzBc+6ZWFGmgCTk2Qt8c=";
   };
 
   depsBuildBuild = [ pkg-config ];
