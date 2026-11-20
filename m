From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xvfb: enable structuredAttrs
Date: Fri, 20 Nov 2026 23:41:47 +0000
Message-ID: <591071.patch.678ce38b6faf@nixpkgs.nixlore.dev>
In-Reply-To: <591071@nixpkgs.nixlore.dev>
References: <591071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591071/commits/678ce38b6fafe410d2855e9bf69c860bb7920f29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xvfb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index 934fade5a795..99c9f950dde9 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -103,6 +103,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dxquartz=false"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X virtual framebuffer";
     longDescription = ''
