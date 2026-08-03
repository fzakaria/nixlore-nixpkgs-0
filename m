From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tweeny: 3.2.1 -> 4.0.0
Date: Mon, 03 Aug 2026 09:02:44 +0000
Message-ID: <548731.patch.81a62b1aabe1@nixpkgs.nixlore.dev>
In-Reply-To: <548731@nixpkgs.nixlore.dev>
References: <548731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548731/commits/81a62b1aabe1930e2429ab08338b783ae83c4f96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/tweeny/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/tweeny/package.nix b/pkgs/by-name/tw/tweeny/package.nix
index 32348b504596..76ef41d8a4cc 100644
--- a/pkgs/by-name/tw/tweeny/package.nix
+++ b/pkgs/by-name/tw/tweeny/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tweeny";
-  version = "3.2.1";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "mobius3";
     repo = "tweeny";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-9nFEI4gignIJaBFW9GDuSJJqeWli6YcKs/uYEL89VsE=";
+    sha256 = "sha256-rh3YxVSP2rcrg+z33nd9XX7Zw54t2lZwUyABSL5w948=";
   };
 
   nativeBuildInputs = [
