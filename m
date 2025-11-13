From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] obfs4: use tag in fetchFromGitLab
Date: Thu, 13 Nov 2025 16:05:34 +0000
Message-ID: <461290.patch.49dface882a0@nixpkgs.nixlore.dev>
In-Reply-To: <461290@nixpkgs.nixlore.dev>
References: <461290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461290/commits/49dface882a033a6c2c583334c5cdc7213c7d58f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
