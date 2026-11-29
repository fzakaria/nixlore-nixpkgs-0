From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] vips: enable __structuredAttrs
Date: Sun, 29 Nov 2026 16:23:42 +0000
Message-ID: <595108.patch.8899d3cd357f@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/8899d3cd357fe50bade7c4d0ad2a7f7cec254634
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vips/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 7d1513605993..b9125fd32bd5 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "vips";
   version = "8.18.8";
 
+  __structuredAttrs = true;
+
   outputs = [
     "bin"
     "out"
