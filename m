From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] obfs4: use tag in fetchFromGitLab
Date: Thu, 20 Nov 2025 15:40:57 +0000
Message-ID: <463509.patch.ad44979337ba@nixpkgs.nixlore.dev>
In-Reply-To: <463509@nixpkgs.nixlore.dev>
References: <463509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463509/commits/ad44979337ba504edba02fe89360c2f9b1678678
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49dface882a033a6c2c583334c5cdc7213c7d58f)
---
 pkgs/by-name/ob/obfs4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obfs4/package.nix b/pkgs/by-name/ob/obfs4/package.nix
index 7a4cd523ae99..4f2fadb408e3 100644
--- a/pkgs/by-name/ob/obfs4/package.nix
+++ b/pkgs/by-name/ob/obfs4/package.nix
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     # We don't use pname = lyrebird and we use the old obfs4 name as the first
     # will collide with lyrebird Gtk3 program.
     repo = "lyrebird";
-    rev = "lyrebird-${finalAttrs.version}";
+    tag = "lyrebird-${finalAttrs.version}";
     hash = "sha256-aPALWvngC/BVQO73yUAykHvEb6T0DZcGMowXINDqhpQ=";
   };
 
