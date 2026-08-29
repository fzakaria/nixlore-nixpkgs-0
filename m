From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wvdial: fix invalid unstable version scheme
Date: Sat, 29 Aug 2026 18:21:05 +0000
Message-ID: <557772.patch.05a4593a9d61@nixpkgs.nixlore.dev>
In-Reply-To: <557772@nixpkgs.nixlore.dev>
References: <557772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557772/commits/05a4593a9d61d858db177a9760ddbfa6ce6ae350
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/wv/wvdial/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wv/wvdial/package.nix b/pkgs/by-name/wv/wvdial/package.nix
index 89324e783570..d5675de12ded 100644
--- a/pkgs/by-name/wv/wvdial/package.nix
+++ b/pkgs/by-name/wv/wvdial/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "wvdial";
-  version = "unstable-2016-06-15";
+  version = "0-unstable-2016-06-15";
 
   src = fetchFromGitea {
     domain = "gitea.osmocom.org";
