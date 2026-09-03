From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gcr_3: enable structuredAttrs
Date: Thu, 03 Sep 2026 21:40:25 +0000
Message-ID: <559662.patch.74fe719dab50@nixpkgs.nixlore.dev>
In-Reply-To: <559662@nixpkgs.nixlore.dev>
References: <559662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559662/commits/74fe719dab50b6142cb874257ba384604d179640
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcr_3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gc/gcr_3/package.nix b/pkgs/by-name/gc/gcr_3/package.nix
index 7a9e079aa30f..62ed7cf25e9c 100644
--- a/pkgs/by-name/gc/gcr_3/package.nix
+++ b/pkgs/by-name/gc/gcr_3/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gcr";
   version = "3.41.2";
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "dev"
