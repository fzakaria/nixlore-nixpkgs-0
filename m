From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unified-memory-framework: set strictDeps and __structuredAttrs
Date: Sun, 19 Apr 2026 21:11:23 +0000
Message-ID: <511559.patch.04e631b3f248@nixpkgs.nixlore.dev>
In-Reply-To: <511559@nixpkgs.nixlore.dev>
References: <511559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511559/commits/04e631b3f248201bfaec0a9a980402f1cad510d9
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unified-memory-framework/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
index 648c5ea22d55..023366a8c95e 100644
--- a/pkgs/by-name/un/unified-memory-framework/package.nix
+++ b/pkgs/by-name/un/unified-memory-framework/package.nix
@@ -62,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1Z65rNsUNeaeSJmxwpEHPbiU4KEDvyrWL9LyAWFsR1c=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   postPatch = ''
     # The CMake tries to find out the version via git.
     # Since we're not in a clone, git describe won't work.
