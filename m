From: "dp" <daniel@flygpost.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mod=5Fdnssd:_fix_dead_Launchpad_patch_URL_=E2=86=92?= =?utf-8?q?_use_Debian_source_URL_Change_sha256_->_hash?=
Date: Mon, 10 Nov 2025 08:48:10 +0000
Message-ID: <460290.patch.5103f8e372bd@nixpkgs.nixlore.dev>
In-Reply-To: <460290@nixpkgs.nixlore.dev>
References: <460290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460290/commits/5103f8e372bdc0a1f5da58601c841f4b6b9846a9
X-GitHub-Login: depeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dish <pyrox@pyrox.dev>
---
 pkgs/servers/http/apache-modules/mod_dnssd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_dnssd/default.nix b/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
index e620e54493ce..eba1fce8eb12 100644
--- a/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
@@ -32,8 +32,8 @@ stdenv.mkDerivation rec {
 
   patches = [
     (fetchpatch {
-      url = "https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/vivid/mod-dnssd/vivid/download/10/debian/patches/port-for-apache2.4.patch";
-      sha256 = "1hgcxwy1q8fsxfqyg95w8m45zbvxzskf1jxd87ljj57l7x1wwp4r";
+      url = "https://sources.debian.org/data/main/m/mod-dnssd/0.6-5/debian/patches/port-for-apache2.4.patch";
+      hash = "sha256-jWWzZDpZdveXlLpo7pN0tMQZkjYUbpz/DRjm6T6pCzY=";
     })
   ];
 
