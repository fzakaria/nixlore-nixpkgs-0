From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-launcher: 9.0.5 -> 9.0.6
Date: Sun, 09 Aug 2026 13:31:56 +0000
Message-ID: <550790.patch.da0810d5136c@nixpkgs.nixlore.dev>
In-Reply-To: <550790@nixpkgs.nixlore.dev>
References: <550790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550790/commits/da0810d5136cfd2fdae87ac6e8ccc1441cce0cb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-launcher/package.nix b/pkgs/by-name/pa/parallel-launcher/package.nix
index 36209a6a1c44..af52524a9d1c 100644
--- a/pkgs/by-name/pa/parallel-launcher/package.nix
+++ b/pkgs/by-name/pa/parallel-launcher/package.nix
@@ -55,13 +55,13 @@ stdenv.mkDerivation (
   in
   {
     pname = "parallel-launcher";
-    version = "9.0.5"; # Check ./parallel-n64-next.nix for updates when updating, too
+    version = "9.0.6"; # Check ./parallel-n64-next.nix for updates when updating, too
 
     src = fetchFromGitLab {
       owner = "parallel-launcher";
       repo = "parallel-launcher";
       tag = reformatVersion finalAttrs.version;
-      hash = "sha256-D+4vPSimIVNY8y7k0QsKZ/47ojgjR8aWBhDqBxY15Zk=";
+      hash = "sha256-7MmKkKkKHMhfjjCPYFYAay27cqccEv+U9abSHi5SU74=";
     };
 
     patches =
