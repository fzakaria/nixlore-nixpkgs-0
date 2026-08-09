From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 13.7.5 -> 13.7.7
Date: Sun, 09 Aug 2026 19:41:09 +0000
Message-ID: <550882.patch.7f70eccdf8a7@nixpkgs.nixlore.dev>
In-Reply-To: <550882@nixpkgs.nixlore.dev>
References: <550882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550882/commits/7f70eccdf8a7ce426c61aad996214c2fda27da4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/deps.json   | 4 ++--
 pkgs/by-name/li/libation/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libation/deps.json b/pkgs/by-name/li/libation/deps.json
index 5d4c8dcab68d..19ca086ebc5c 100644
--- a/pkgs/by-name/li/libation/deps.json
+++ b/pkgs/by-name/li/libation/deps.json
@@ -11,8 +11,8 @@
   },
   {
     "pname": "AudibleApi",
-    "version": "10.3.4.1",
-    "hash": "sha256-yVUAaQmS6IkGoW71cBhINMhKonMi+s5djj7Va1R1TAI="
+    "version": "10.3.5.1",
+    "hash": "sha256-1OkZYVRQggRshGW+OoTqTmfI/au+1CzMA4jLuTktnR4="
   },
   {
     "pname": "Avalonia",
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index fcc23f6918ed..cda0986ea569 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -16,13 +16,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "13.7.5";
+  version = "13.7.7";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     tag = "v${version}";
-    hash = "sha256-zk95eYZaZ5p+aLraggm8s/a1WDKBPiE1D34H7bM5iR0=";
+    hash = "sha256-IjW1L/p9dt3T+x7u+/4nvjQFdLeH+vcvmOOkxTVSVRk=";
   };
 
   sourceRoot = "${src.name}/Source";
