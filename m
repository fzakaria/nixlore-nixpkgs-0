From: "Mars-Wave" <57585293+Mars-Wave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdisplays: 1.1.3 -> 1.3.0
Date: Mon, 28 Sep 2026 13:31:29 +0000
Message-ID: <567876.patch.01c999a324ed@nixpkgs.nixlore.dev>
In-Reply-To: <567876@nixpkgs.nixlore.dev>
References: <567876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567876/commits/01c999a324ed0230b456935c14f232464af64a8a
X-GitHub-Login: Mars-Wave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdisplays/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wd/wdisplays/package.nix b/pkgs/by-name/wd/wdisplays/package.nix
index 0b31a4f4b060..47c9130724e9 100644
--- a/pkgs/by-name/wd/wdisplays/package.nix
+++ b/pkgs/by-name/wd/wdisplays/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wdisplays";
-  version = "1.1.3";
+  version = "1.3.0";
 
   nativeBuildInputs = [
     meson
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "artizirk";
     repo = "wdisplays";
     rev = finalAttrs.version;
-    sha256 = "sha256-KabaW2BH4zAS0xWkzCM8YaAnP/hkZL7Wq3EARantRis=";
+    sha256 = "sha256-y8tE3R0kGWVSqPFcT8EX2PBIwpdnyAaxICyXJ4J9NCA=";
   };
 
   meta = {
