From: "Casper E A C Clemence" <maninalift@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add expat to tagetPkgs, making it available to the VST plugin
Date: Wed, 24 Jun 2026 09:15:32 +0000
Message-ID: <534871.patch.789e89a3d5a8@nixpkgs.nixlore.dev>
In-Reply-To: <534871@nixpkgs.nixlore.dev>
References: <534871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534871/commits/789e89a3d5a81bbce4086ead80cb4a0259736a2e
X-GitHub-Login: maninalift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decent-sampler/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 7026c890da24..ece7110d3c58 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -81,6 +81,7 @@ buildFHSEnv {
     freetype
     nghttp2
     libx11
+    expat
   ];
 
   runScript = "decent-sampler";
