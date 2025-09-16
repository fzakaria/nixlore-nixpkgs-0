From: "vik" <vik@vidh.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebot: 5.1.7 -> 5.2.0
Date: Tue, 16 Sep 2025 17:28:06 +0000
Message-ID: <443518.patch.346a38ed37ab@nixpkgs.nixlore.dev>
In-Reply-To: <443518@nixpkgs.nixlore.dev>
References: <443518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443518/commits/346a38ed37aba21ffa7135dc1f49b1c5d29ee0b5
X-GitHub-Login: vikrtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
index 51fda20db0df..3914c825f397 100644
--- a/pkgs/by-name/fi/filebot/package.nix
+++ b/pkgs/by-name/fi/filebot/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "filebot";
-  version = "5.1.7";
+  version = "5.2.0";
 
   src = fetchurl {
     url = "https://web.archive.org/web/20230917142929/https://get.filebot.net/filebot/FileBot_${finalAttrs.version}/FileBot_${finalAttrs.version}-portable.tar.xz";
-    hash = "sha256-GpjWo2+AsT0hD3CJJ8Pf/K5TbWtG0ZE2tIpH/UEGTws=";
+    hash = "sha256-OcXXKaZcBuP584SJWeQB+aaxO0kih6Oiud0Vm8e9kPo=";
   };
 
   unpackPhase = "tar xvf $src";
