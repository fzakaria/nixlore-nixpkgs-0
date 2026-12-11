From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozillavpn: 2.40.1 -> 2.41.0
Date: Fri, 11 Dec 2026 02:31:55 +0000
Message-ID: <600593.patch.07377a1909ed@nixpkgs.nixlore.dev>
In-Reply-To: <600593@nixpkgs.nixlore.dev>
References: <600593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600593/commits/07377a1909ed5e32b86f66830687ca852e707758
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bc21aae1d8d7247563818e8cf5238edcabbe38d)
---
 pkgs/by-name/mo/mozillavpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
index d23f9a2bf826..bec81521f9a1 100644
--- a/pkgs/by-name/mo/mozillavpn/package.nix
+++ b/pkgs/by-name/mo/mozillavpn/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mozillavpn";
-  version = "2.40.1";
+  version = "2.41.0";
   src = fetchFromGitHub {
     owner = "mozilla-mobile";
     repo = "mozilla-vpn-client";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-3L892Q4BIicahoAAqyqZD0Y42fwmGrzUjlPlTgKwdQc=";
+    hash = "sha256-METKAZ8c7trfs7XyoQz/mjovIJ/+PLQinxwa/jyg7Jw=";
   };
   patches = [
   ];
