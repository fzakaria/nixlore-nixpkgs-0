From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] murex: 7.3.1232 -> 7.4.2002
Date: Sun, 15 Nov 2026 11:20:28 +0000
Message-ID: <588552.patch.aa5556bc1dc3@nixpkgs.nixlore.dev>
In-Reply-To: <588552@nixpkgs.nixlore.dev>
References: <588552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588552/commits/aa5556bc1dc34f63d7a330da8fcfde60077a9d5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/murex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/murex/package.nix b/pkgs/by-name/mu/murex/package.nix
index e61865e39629..521e20e16703 100644
--- a/pkgs/by-name/mu/murex/package.nix
+++ b/pkgs/by-name/mu/murex/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "murex";
-  version = "7.3.1232";
+  version = "7.4.2002";
 
   src = fetchFromGitHub {
     owner = "lmorg";
     repo = "murex";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-eehiXcUJNc/5FTjsIiJSW/r1hSHdqUFBAf4kEOQgKig=";
+    sha256 = "sha256-XH+6feN12QpyFVRnEy0WVnAqreBVTIcrMc7I3kfaazA=";
   };
 
-  vendorHash = "sha256-NFujuX0lIse0DgcHl670CoPdpekKdjhJxwE8Jlb/atk=";
+  vendorHash = "sha256-YHGLx7OnEApfSpXP2aokJMWtGsSLsa0juvRRuG6lICg=";
 
   subPackages = [ "." ];
 
