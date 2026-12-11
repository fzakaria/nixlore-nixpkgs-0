From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] alephone: 1.11 -> 1.11.1
Date: Fri, 11 Dec 2026 11:43:06 +0000
Message-ID: <600745.patch.bbb1bc7c2da3@nixpkgs.nixlore.dev>
In-Reply-To: <600745@nixpkgs.nixlore.dev>
References: <600745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600745/commits/bbb1bc7c2da3537ecd54152801a0f96b52b3c89d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/al/alephone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index 5df2542d7234..444f99b76205 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -36,15 +36,15 @@ stdenv.mkDerivation (finalAttrs: {
     "icons"
   ];
   pname = "alephone";
-  version = "1.11";
+  version = "1.11.1";
 
   src = fetchurl {
     url =
       let
-        date = "20250829";
+        date = "20260930";
       in
       "https://github.com/Aleph-One-Marathon/alephone/releases/download/release-${date}/AlephOne-${date}.tar.bz2";
-    hash = "sha256-58RHA0qjXdhcpoNt2DZwNMT0USqg0U6XgdcDOUYJiAY=";
+    hash = "sha256-IxFMP0tCqb518DnDPmiPy7uhpfQyHoNUhKGmdDcirHM=";
   };
 
   nativeBuildInputs = [
