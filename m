From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 13.1.3 -> 13.1.4
Date: Wed, 28 Jan 2026 10:53:02 +0000
Message-ID: <484688.patch.132cf7007dd4@nixpkgs.nixlore.dev>
In-Reply-To: <484688@nixpkgs.nixlore.dev>
References: <484688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484688/commits/132cf7007dd4ecb8fdad2d3f7bee68ad40ee48c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/deps.json   | 8 ++++----
 pkgs/by-name/li/libation/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libation/deps.json b/pkgs/by-name/li/libation/deps.json
index 8475769658d2..21ae112a1a8f 100644
--- a/pkgs/by-name/li/libation/deps.json
+++ b/pkgs/by-name/li/libation/deps.json
@@ -1,13 +1,13 @@
 [
   {
     "pname": "AAXClean",
-    "version": "2.1.0.1",
-    "hash": "sha256-dQJKHzET1QXKwxXqEb6X/B+vN6f8tF5jchxSGxUVeTs="
+    "version": "2.1.1.1",
+    "hash": "sha256-SjM74bfcqb3L6Ux+crofEsOWoHB0O78afNrld9WEFY0="
   },
   {
     "pname": "AAXClean.Codecs",
-    "version": "2.1.3.1",
-    "hash": "sha256-GeIQgSPzAhpNfulGWA9tJmnFDN1CsSnerq9rKaK8poE="
+    "version": "2.1.3.2",
+    "hash": "sha256-la4yuCQi75bCRr700CDD2huNEjk5ZKrTzwrtuUjyWAk="
   },
   {
     "pname": "AudibleApi",
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 05082cc8beda..4a100780ccfc 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -15,13 +15,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "13.1.3";
+  version = "13.1.4";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     tag = "v${version}";
-    hash = "sha256-gK0UZ+3EZGVEiy+O47GhU4wsHmdPIbrHWyHnUOtWrm8=";
+    hash = "sha256-KKdyDBT+EAqOVRxt3SH05Kd+u3g3O40MNZbrwc3GeFQ=";
   };
 
   sourceRoot = "${src.name}/Source";
