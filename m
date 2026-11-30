From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpac-unstable: 26.07.0-unstable-2026-11-18 -> 26.07.0-unstable-2026-12-09
Date: Mon, 30 Nov 2026 11:49:22 +0000
Message-ID: <595530.patch.7f46752bec53@nixpkgs.nixlore.dev>
In-Reply-To: <595530@nixpkgs.nixlore.dev>
References: <595530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595530/commits/7f46752bec53f0d6b20a98e1e3aef5e07f337131
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 56b580dd6fd2..0fbfb9a2ed19 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -86,12 +86,12 @@ let
     };
   };
   unstable = {
-    version = "26.07.0-unstable-2026-11-18";
+    version = "26.07.0-unstable-2026-12-09";
     src = fetchFromGitHub {
       owner = "gpac";
       repo = "gpac";
-      rev = "f1991b1b0437182b66e710a4da22d8f081c76c95";
-      hash = "sha256-BTM7RAXFZtiGEIVqLZnYckhMYkglf2yr1DhsIWyjdMg=";
+      rev = "9477477031be16164a33c8aad6a1247ee5a5f790";
+      hash = "sha256-0vBOT49HA3AZ8Tvj9kik1jKaIXPfPabFH/WCsm9Q+7Q=";
     };
     updateScript = unstableGitUpdater {
       tagFormat = "v*";
