From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-resume: 2.14.0 -> 2.14.3
Date: Fri, 13 Nov 2026 04:18:18 +0000
Message-ID: <587504.patch.6ee894210443@nixpkgs.nixlore.dev>
In-Reply-To: <587504@nixpkgs.nixlore.dev>
References: <587504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587504/commits/6ee894210443fe8c669245168cc01b386cc4e696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-resume/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fast-resume/package.nix b/pkgs/by-name/fa/fast-resume/package.nix
index dbb4f13d3ec0..37f4d6091548 100644
--- a/pkgs/by-name/fa/fast-resume/package.nix
+++ b/pkgs/by-name/fa/fast-resume/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fast-resume";
-  version = "2.14.0";
+  version = "2.14.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "angristan";
     repo = "fast-resume";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J8KCli0q7BiUU1eXbbWfkYWvKaNgMY0GtfG+nwb8qOg=";
+    hash = "sha256-ptLdVz27CyLZ2sebE3bnhKvIdbBbpEdr5fHqY7HNw34=";
   };
 
-  cargoHash = "sha256-2TaKJfNGbhzB17KUFyJp27DBRt3S8QnpqS8xvdZPjIs=";
+  cargoHash = "sha256-zEK3dmgzx7GO77vAZfE6WTVR43iCohpC4maMXl8uKKs=";
 
   nativeBuildInputs = [
     pkg-config
