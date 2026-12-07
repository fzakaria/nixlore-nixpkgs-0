From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] uradvd: __structuredAttrs = true
Date: Mon, 07 Dec 2026 02:00:13 +0000
Message-ID: <598551.patch.afe217468923@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551/commits/afe217468923472d75617b5aa6aaa3fbf4c7ab84
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/uradvd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
index 71a0729b5541..2ee2c82900c5 100644
--- a/pkgs/by-name/ur/uradvd/package.nix
+++ b/pkgs/by-name/ur/uradvd/package.nix
@@ -10,6 +10,7 @@
 stdenv.mkDerivation {
   pname = "uradvd";
   version = "r26-1e64364d";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "freifunk-gluon";
