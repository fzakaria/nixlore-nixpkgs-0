From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kythe: 0.0.75 -> 0.0.76
Date: Thu, 16 Jul 2026 07:51:34 +0000
Message-ID: <542496.patch.2ab89ffc971a@nixpkgs.nixlore.dev>
In-Reply-To: <542496@nixpkgs.nixlore.dev>
References: <542496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542496/commits/2ab89ffc971a306411975baedf213e28eac70fd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ky/kythe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ky/kythe/package.nix b/pkgs/by-name/ky/kythe/package.nix
index b9d536501b3a..47fba89db82b 100644
--- a/pkgs/by-name/ky/kythe/package.nix
+++ b/pkgs/by-name/ky/kythe/package.nix
@@ -7,12 +7,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.0.75";
+  version = "0.0.76";
   pname = "kythe";
 
   src = fetchurl {
     url = "https://github.com/kythe/kythe/releases/download/v${finalAttrs.version}/kythe-v${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-ZFZh3kt32UeqAl8AYbvrwjhqRVWtgyI/3k+Vb4/jAGo=";
+    sha256 = "sha256-7qQw91Y9uAXJnk0aQnymDXrvAc7HZpmGUpz+LCYpY1Y=";
   };
 
   buildInputs = [ binutils ];
