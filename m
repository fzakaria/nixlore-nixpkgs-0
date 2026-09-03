From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glibmm_2_68: enable structuredAttrs and strictDeps
Date: Thu, 03 Sep 2026 23:04:24 +0000
Message-ID: <559692.patch.5be4a6998407@nixpkgs.nixlore.dev>
In-Reply-To: <559692@nixpkgs.nixlore.dev>
References: <559692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559692/commits/5be4a6998407cf694b41cf02a30a0d85c11420ef
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glibmm_2_68/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/glibmm_2_68/package.nix b/pkgs/by-name/gl/glibmm_2_68/package.nix
index e752e91f073a..50c31a228c78 100644
--- a/pkgs/by-name/gl/glibmm_2_68/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_68/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "glibmm";
   version = "2.88.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
