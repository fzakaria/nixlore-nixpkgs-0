From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eventstore: 24.10.6 -> 24.10.13
Date: Sun, 07 Sep 2025 18:25:21 +0000
Message-ID: <441004.patch.25f3e603abed@nixpkgs.nixlore.dev>
In-Reply-To: <441004@nixpkgs.nixlore.dev>
References: <441004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441004/commits/25f3e603abed16b480470f751bbedd7584b62dc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/eventstore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/eventstore/package.nix b/pkgs/by-name/ev/eventstore/package.nix
index 51452be3c28b..760a1ae3010e 100644
--- a/pkgs/by-name/ev/eventstore/package.nix
+++ b/pkgs/by-name/ev/eventstore/package.nix
@@ -16,13 +16,13 @@ in
 
 buildDotnetModule rec {
   pname = "EventStore";
-  version = "24.10.6";
+  version = "24.10.13";
 
   src = fetchFromGitHub {
     owner = "EventStore";
     repo = "EventStore";
     tag = "v${version}";
-    hash = "sha256-8/sagvMyJ1/onGMuJ28QLWI5M8dBDWyGOcZKUv3PJsQ=";
+    hash = "sha256-StrFLQeeKdkvnYPTzMe7rE7PgW2Rij8avB/BT5FmJvg=";
     leaveDotGit = true;
   };
 
