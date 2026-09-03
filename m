From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gcr_4: enable structuredAttrs
Date: Thu, 03 Sep 2026 21:40:26 +0000
Message-ID: <559662.patch.bb7f06803a8c@nixpkgs.nixlore.dev>
In-Reply-To: <559662@nixpkgs.nixlore.dev>
References: <559662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559662/commits/bb7f06803a8c843026e982cfb62c3cbc03893063
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcr_4/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gc/gcr_4/package.nix b/pkgs/by-name/gc/gcr_4/package.nix
index 9527d9837cb0..229d8e89d4a4 100644
--- a/pkgs/by-name/gc/gcr_4/package.nix
+++ b/pkgs/by-name/gc/gcr_4/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gcr";
   version = "4.4.0.1";
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "bin"
