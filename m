From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yank: 1.3.0 -> 1.4.0
Date: Fri, 17 Jul 2026 03:32:20 +0000
Message-ID: <542803.patch.f2a3ced76689@nixpkgs.nixlore.dev>
In-Reply-To: <542803@nixpkgs.nixlore.dev>
References: <542803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542803/commits/f2a3ced76689f41bd6c65630f03673d4bafb6304
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yank/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yank/package.nix b/pkgs/by-name/ya/yank/package.nix
index e17572fdd032..5913dbc8f535 100644
--- a/pkgs/by-name/ya/yank/package.nix
+++ b/pkgs/by-name/ya/yank/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yank";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "mptre";
     repo = "yank";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-sZiZki2Zl0Tfmls5KrLGxT94Bdf9TA9EwoaLoFOX9B4=";
+    sha256 = "sha256-JSkUBKQKl5TlpA2MSk6Lt2n1L8MdhLKzH/urYkOqlJo=";
   };
 
   installFlags = [ "PREFIX=$(out)" ];
