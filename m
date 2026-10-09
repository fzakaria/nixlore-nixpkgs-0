From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subsurface: 6.0.5707 -> 6.0.5841
Date: Fri, 09 Oct 2026 06:53:19 +0000
Message-ID: <572029.patch.6ca3c8f613c5@nixpkgs.nixlore.dev>
In-Reply-To: <572029@nixpkgs.nixlore.dev>
References: <572029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572029/commits/6ca3c8f613c5f3afa010ea21a32fe0f4241351ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subsurface/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/subsurface/package.nix b/pkgs/by-name/su/subsurface/package.nix
index e1ec6b180070..a3f9a81ad645 100644
--- a/pkgs/by-name/su/subsurface/package.nix
+++ b/pkgs/by-name/su/subsurface/package.nix
@@ -23,14 +23,14 @@
 }:
 
 let
-  version = "6.0.5707";
+  version = "6.0.5841";
 
   subsurfaceSrc = (
     fetchFromGitHub {
       owner = "Subsurface";
       repo = "subsurface";
-      rev = "bb47bfa2834dea073e5a709051dbda8405e3de16";
-      hash = "sha256-Z/hoCNCJyPENZdT87rxbirUTCumMhf7P0jLe5OddFEk=";
+      rev = "815f7c6f346a9a1d0ab95a344d1dbdbae01c859e";
+      hash = "sha256-FGxuuAnGU/528OVX5Dh53nADPugCDm+SYZfq0GmsOj8=";
       fetchSubmodules = true;
     }
   );
