From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: 2.20261103.0 -> 2.20261114.0
Date: Sun, 15 Nov 2026 18:33:10 +0000
Message-ID: <588695.patch.3129ff129daf@nixpkgs.nixlore.dev>
In-Reply-To: <588695@nixpkgs.nixlore.dev>
References: <588695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588695/commits/3129ff129daf5d12ed8fb63fb4c37d7cfc1e8129
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iv-org/invidious/blob/refs/tags/v2.20261114.0/CHANGELOG.md
(cherry picked from commit a40f9f84ae7a2660ed9efb69faad811b30f85965)
---
 pkgs/by-name/in/invidious/shards.nix    | 8 ++++----
 pkgs/by-name/in/invidious/versions.json | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/in/invidious/shards.nix b/pkgs/by-name/in/invidious/shards.nix
index 7bcc41973201..067b4c0c2d73 100644
--- a/pkgs/by-name/in/invidious/shards.nix
+++ b/pkgs/by-name/in/invidious/shards.nix
@@ -6,8 +6,8 @@
   };
   "athena-negotiation" = {
     url = "https://github.com/athena-framework/negotiation.git";
-    rev = "v0.1.1";
-    sha256 = "1vkk59lqrxb0l8kyzs114i3c18zb2bdiah2xhazkk8q7x6fz4yzk";
+    rev = "v0.2.0";
+    sha256 = "1rs79czg0v2bp1m5cxwkcg98qwn3rmr5wj2k1p4xr19cnfi4izav";
   };
   "backtracer" = {
     url = "https://github.com/sija/backtracer.cr.git";
@@ -26,8 +26,8 @@
   };
   "http_proxy" = {
     url = "https://github.com/mamantoha/http_proxy.git";
-    rev = "v0.10.3";
-    sha256 = "1hgghjy611m9bbmq8drvzs30mymkq2s4d18lp19543qls58h80vs";
+    rev = "v0.17.0";
+    sha256 = "0a2xkw02542npnqz3wp2gqv9ypxavj8h5cm0jvsgx6i8bmf0f2ak";
   };
   "kemal" = {
     url = "https://github.com/kemalcr/kemal.git";
diff --git a/pkgs/by-name/in/invidious/versions.json b/pkgs/by-name/in/invidious/versions.json
index f1670e5aea68..7bf26e15afef 100644
--- a/pkgs/by-name/in/invidious/versions.json
+++ b/pkgs/by-name/in/invidious/versions.json
@@ -1,9 +1,9 @@
 {
   "invidious": {
-    "hash": "sha256-tgMNJ54GQ+ENUFHojfYACJ+aRxIoQ+YTiVHkxmpVTnw=",
-    "version": "2.20261103.0",
-    "date": "2026.11.03",
-    "commit": "619529ae"
+    "hash": "sha256-0qdnl4SMqu5RJOnSfaa570JuNDoqgnuMMqAcxbdJhIU=",
+    "version": "2.20261114.0",
+    "date": "2026.11.14",
+    "commit": "4e9d20dd"
   },
   "videojs": {
     "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4="
