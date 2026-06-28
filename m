From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] invidious: enable __structuredAttrs
Date: Sun, 28 Jun 2026 22:48:46 +0000
Message-ID: <536476.patch.32b1a373732e@nixpkgs.nixlore.dev>
In-Reply-To: <536476@nixpkgs.nixlore.dev>
References: <536476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536476/commits/32b1a373732e2560eb6d1fed01cf7c57be9edb46
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f996d69b98daf1c220cb78ac362bca8867011f25)
---
 pkgs/by-name/in/invidious/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index e32b5816a5e9..589f0e55d209 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -31,6 +31,7 @@ in
 crystal.buildCrystalPackage rec {
   pname = "invidious";
   inherit (versions.invidious) version;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "iv-org";
