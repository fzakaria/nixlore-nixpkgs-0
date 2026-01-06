From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] starlark: 0-unstable-2025-12-22 -> 0-unstable-2026-01-02
Date: Tue, 06 Jan 2026 06:00:50 +0000
Message-ID: <477364.patch.1ab22cd410ff@nixpkgs.nixlore.dev>
In-Reply-To: <477364@nixpkgs.nixlore.dev>
References: <477364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477364/commits/1ab22cd410ff858656b32eeb652d361d62df3bae
X-GitHub-Login: pslind17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starlark/package.nix b/pkgs/by-name/st/starlark/package.nix
index 7186bd2b4f85..1bba566daa00 100644
--- a/pkgs/by-name/st/starlark/package.nix
+++ b/pkgs/by-name/st/starlark/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule {
   pname = "starlark";
-  version = "0-unstable-2025-12-22";
+  version = "0-unstable-2026-01-02";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "starlark-go";
-    rev = "15019ee33dea8b618e081116e29a613c9aa050ea";
-    hash = "sha256-BIWOmJwtTxjXTc48Mamm6uqPTNd7DMeURfQ2rYX4Ecs=";
+    rev = "3fee463870c9e2f24e391952f5cf5e95463357b4";
+    hash = "sha256-5tqa2W7OxBJJzO187LSwDluwjGIbFtMvOjhHpgaNGZk=";
   };
 
   vendorHash = "sha256-8drlCBy+KROyqXzm/c+HBe/bMVOyvwRoLHxOApJhMfo=";
