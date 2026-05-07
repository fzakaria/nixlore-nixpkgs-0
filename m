From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skribilo: remove ploticus default dependency
Date: Thu, 07 May 2026 10:22:16 +0000
Message-ID: <517624.patch.bc0fc38cc18e@nixpkgs.nixlore.dev>
In-Reply-To: <517624@nixpkgs.nixlore.dev>
References: <517624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517624/commits/bc0fc38cc18e4b26d62a645e8e1107963c0a5ddb
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skribilo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/skribilo/package.nix b/pkgs/by-name/sk/skribilo/package.nix
index 827b25528a36..0150e5bda824 100644
--- a/pkgs/by-name/sk/skribilo/package.nix
+++ b/pkgs/by-name/sk/skribilo/package.nix
@@ -15,7 +15,7 @@
   emacs,
   enableLout ? stdenv.hostPlatform.isLinux,
   lout,
-  enablePloticus ? stdenv.hostPlatform.isLinux,
+  enablePloticus ? false,
   ploticus,
   enableTex ? true,
   texliveSmall,
