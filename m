From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmscube: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:45:15 +0000
Message-ID: <565846.patch.69e1a577ea36@nixpkgs.nixlore.dev>
In-Reply-To: <565846@nixpkgs.nixlore.dev>
References: <565846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565846/commits/69e1a577ea361c158cf833e7e4963d6d5a9cbfec
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/km/kmscube/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/km/kmscube/package.nix b/pkgs/by-name/km/kmscube/package.nix
index d6adff030206..13eb95be5cfd 100644
--- a/pkgs/by-name/km/kmscube/package.nix
+++ b/pkgs/by-name/km/kmscube/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation {
   pname = "kmscube";
-  version = "unstable-2023-09-25";
+  version = "0-unstable-2023-09-25";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
