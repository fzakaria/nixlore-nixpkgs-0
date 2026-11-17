From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdigidocpp: 4.5.1 -> 4.5.2
Date: Tue, 17 Nov 2026 14:25:31 +0000
Message-ID: <589537.patch.8bdde61e5faa@nixpkgs.nixlore.dev>
In-Reply-To: <589537@nixpkgs.nixlore.dev>
References: <589537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589537/commits/8bdde61e5faa81a46a7ddf1f134999c40d037717
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdigidocpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdigidocpp/package.nix b/pkgs/by-name/li/libdigidocpp/package.nix
index 8ca53895155d..707d69ef0eec 100644
--- a/pkgs/by-name/li/libdigidocpp/package.nix
+++ b/pkgs/by-name/li/libdigidocpp/package.nix
@@ -16,14 +16,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "4.5.1";
+  version = "4.5.2";
   pname = "libdigidocpp";
 
   src = fetchFromGitHub {
     owner = "open-eid";
     repo = "libdigidocpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LT2JQwrliec3/tttu0SehhOnO+IL+IOLyk9L1tLsuuw=";
+    hash = "sha256-Ml5sQoQ1Xhr8O7zSROa3EX0hYoh684HYMpHhESHMruo=";
   };
 
   nativeBuildInputs = [
