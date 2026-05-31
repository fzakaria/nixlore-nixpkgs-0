From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] catt: drop RossSmyth from maintainers
Date: Sun, 31 May 2026 03:18:11 +0000
Message-ID: <526206.patch.eb1603a992e3@nixpkgs.nixlore.dev>
In-Reply-To: <526206@nixpkgs.nixlore.dev>
References: <526206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526206/commits/eb1603a992e32fa99a86583f81fb309d90abcf30
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catt/package.nix b/pkgs/by-name/ca/catt/package.nix
index 00554fb8ed32..3cb3aa427faa 100644
--- a/pkgs/by-name/ca/catt/package.nix
+++ b/pkgs/by-name/ca/catt/package.nix
@@ -36,7 +36,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/skorokithakis/catt";
     changelog = "https://github.com/skorokithakis/catt/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.RossSmyth ];
+    maintainers = [ ];
     mainProgram = "catt";
   };
 })
