From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsv: 1.4.3 -> 1.4.4
Date: Thu, 15 Oct 2026 19:11:58 +0000
Message-ID: <574562.patch.1a5e5cde38e9@nixpkgs.nixlore.dev>
In-Reply-To: <574562@nixpkgs.nixlore.dev>
References: <574562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574562/commits/1a5e5cde38e9bf93c3543ca589440ea74d3fca0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsv/package.nix b/pkgs/by-name/zs/zsv/package.nix
index 7dda07348f8e..35ce81a364fe 100644
--- a/pkgs/by-name/zs/zsv/package.nix
+++ b/pkgs/by-name/zs/zsv/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsv";
-  version = "1.4.3";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "liquidaty";
     repo = "zsv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O3L7GJqujzYpWvhrLb7qMPmiWF0ZyPFhDjvsUQXjhzQ=";
+    hash = "sha256-OpmT4qRJU67bdgSSZeSCOSlkTkklviHbjmQQOF0mS1E=";
   };
 
   buildInputs = [ jq ];
