From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mjpegtools: enable structuredAttrs
Date: Sat, 05 Dec 2026 15:05:15 +0000
Message-ID: <597961.patch.b1a79ac6f20d@nixpkgs.nixlore.dev>
In-Reply-To: <597961@nixpkgs.nixlore.dev>
References: <597961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597961/commits/b1a79ac6f20d25e989fbb5e746401537e6d310b8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjpegtools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mj/mjpegtools/package.nix b/pkgs/by-name/mj/mjpegtools/package.nix
index b669d0db2eb9..69801a2a1d73 100644
--- a/pkgs/by-name/mj/mjpegtools/package.nix
+++ b/pkgs/by-name/mj/mjpegtools/package.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Suite of programs for processing MPEG or MJPEG video";
     homepage = "http://mjpeg.sourceforge.net/";
