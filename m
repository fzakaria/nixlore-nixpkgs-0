From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdb: enable structuredAttrs
Date: Mon, 23 Nov 2026 20:08:59 +0000
Message-ID: <592242.patch.72535b2d7928@nixpkgs.nixlore.dev>
In-Reply-To: <592242@nixpkgs.nixlore.dev>
References: <592242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592242/commits/72535b2d7928542bd211a6b42d24337db8439294
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 5766fac7a9eb..f0be9588be8e 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -219,6 +219,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "GNU Project debugger";
     mainProgram = "${targetPrefix}gdb";
