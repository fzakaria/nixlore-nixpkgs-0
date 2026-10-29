From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] invidious: 2.20260804.1 -> 2.20261022.0
Date: Thu, 29 Oct 2026 01:01:09 +0000
Message-ID: <580329.patch.c2036dcc215a@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/c2036dcc215a8e9aa03fa61a92e71558ac625b88
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1c29ac07e2c9ad2eb2a9e18b584bbd5a8f1f773)
---
 pkgs/by-name/in/invidious/shards.nix    | 8 ++++----
 pkgs/by-name/in/invidious/versions.json | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/in/invidious/shards.nix b/pkgs/by-name/in/invidious/shards.nix
index 10bf5a205d6d..7bcc41973201 100644
--- a/pkgs/by-name/in/invidious/shards.nix
+++ b/pkgs/by-name/in/invidious/shards.nix
@@ -1,8 +1,8 @@
 {
   "ameba" = {
     url = "https://github.com/crystal-ameba/ameba.git";
-    rev = "v1.6.1";
-    sha256 = "1qlgqpgycfxvvrfzih7b9ayb6fvkffz5aw0msbj70z2q7wvsq29p";
+    rev = "v1.7.0";
+    sha256 = "0blfyizcajyrgbfxhiwnvf1xmz3wfx6kpf9jf8x7daxihany4r9z";
   };
   "athena-negotiation" = {
     url = "https://github.com/athena-framework/negotiation.git";
@@ -51,8 +51,8 @@
   };
   "spectator" = {
     url = "https://github.com/icy-arctic-fox/spectator.git";
-    rev = "v0.10.6";
-    sha256 = "0w6mv1q44is2m19pyspkyiwm84h55nchsm4pp82gdbb0j9ylhckx";
+    rev = "v0.12.4";
+    sha256 = "1ykq1h7xl7zdssgk4ml8x3g17k4q0mz6kfddqjryx7xzd91s3x2y";
   };
   "sqlite3" = {
     url = "https://github.com/crystal-lang/crystal-sqlite3.git";
diff --git a/pkgs/by-name/in/invidious/versions.json b/pkgs/by-name/in/invidious/versions.json
index ebb5356deb3c..81d633a140e2 100644
--- a/pkgs/by-name/in/invidious/versions.json
+++ b/pkgs/by-name/in/invidious/versions.json
@@ -1,9 +1,9 @@
 {
   "invidious": {
     "hash": "sha256-YO+aJXphVfplAOjLtpTcWcqMcWgv4SHgoWNWhPOnz2M=",
-    "version": "2.20260804.1",
-    "date": "2026.08.04",
-    "commit": "48c6110a"
+    "version": "2.20261022.0",
+    "date": "2026.10.22",
+    "commit": "af3214a1"
   },
   "videojs": {
     "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4="
