From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-lazer: 2026.921.0 -> 2026.1005.0
Date: Mon, 05 Oct 2026 13:43:20 +0000
Message-ID: <570518.patch.1d178ac59007@nixpkgs.nixlore.dev>
In-Reply-To: <570518@nixpkgs.nixlore.dev>
References: <570518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570518/commits/1d178ac5900735a3a466236fd4ff2d52e241587b
X-GitHub-Login: cubewhy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer/deps.json   | 8 ++++----
 pkgs/by-name/os/osu-lazer/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/deps.json b/pkgs/by-name/os/osu-lazer/deps.json
index 73594cc4fba2..ef352fd3a1ee 100644
--- a/pkgs/by-name/os/osu-lazer/deps.json
+++ b/pkgs/by-name/os/osu-lazer/deps.json
@@ -581,8 +581,8 @@
   },
   {
     "pname": "ppy.osu.Framework",
-    "version": "2026.921.0",
-    "hash": "sha256-0Ft3vUaE8LIerpC6AFOhFKHXzdNZ9doIV7bVinHUuTg="
+    "version": "2026.1005.0",
+    "hash": "sha256-bvkW4xTMjkJ9OmzIQ3Nv8BU4OjiURBYp2LfNNHT//fo="
   },
   {
     "pname": "ppy.osu.Framework.NativeLibs",
@@ -611,8 +611,8 @@
   },
   {
     "pname": "ppy.SDL3-CS",
-    "version": "2026.722.0",
-    "hash": "sha256-PtYY+EPl3sicWR0iJhtAyinejPvK95xqYJwNdNjmylk="
+    "version": "2026.1002.1",
+    "hash": "sha256-xUUBUf+2q/R52c9tNvMx/1OuP71MYzX0yobm4QSWNWg="
   },
   {
     "pname": "ppy.Veldrid",
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index e4b25dcaa3dd..44c44adaccf3 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -23,13 +23,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "osu-lazer";
-  version = "2026.921.0";
+  version = "2026.1005.0";
 
   src = fetchFromGitHub {
     owner = "ppy";
     repo = "osu";
     tag = "${finalAttrs.version}-lazer";
-    hash = "sha256-/1h23G6ag9VuApG4TXocozWiT+F7bG5WE0m1E7XLoT0=";
+    hash = "sha256-CjD7urrR0+9p0UWxl28AsmbSZVLTCMHvyrTohRzpvPU=";
   };
 
   projectFile = "osu.Desktop/osu.Desktop.csproj";
