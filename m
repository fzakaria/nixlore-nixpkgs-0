From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpsd: enable strictDeps
Date: Fri, 04 Dec 2026 08:13:00 +0000
Message-ID: <597402.patch.0726b9f38358@nixpkgs.nixlore.dev>
In-Reply-To: <597402@nixpkgs.nixlore.dev>
References: <597402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597402/commits/0726b9f38358f1a6b2d612c220be4d22495bddf7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpsd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 90c1cc442780..865ffe99f73f 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cveTfzbZj7NI6foEStHnKVWYLsWThgmxjk7nyeBPg/I=";
   };
 
+  strictDeps = true;
+
   # TODO: render & install HTML documentation using asciidoctor
   nativeBuildInputs = [
     pkg-config
