From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boogie: 3.5.4 -> 3.5.5
Date: Mon, 04 Aug 2025 12:41:40 +0000
Message-ID: <430909.patch.269c84bc2135@nixpkgs.nixlore.dev>
In-Reply-To: <430909@nixpkgs.nixlore.dev>
References: <430909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430909/commits/269c84bc2135e9a5cd4ac513e99636ac546f21c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boogie/deps.json   | 4 ++--
 pkgs/by-name/bo/boogie/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/boogie/deps.json b/pkgs/by-name/bo/boogie/deps.json
index 0f2b839942d4..0e9ee99f73dd 100644
--- a/pkgs/by-name/bo/boogie/deps.json
+++ b/pkgs/by-name/bo/boogie/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "CocoR",
-    "version": "2014.12.24",
-    "hash": "sha256-Qh3bhGKcXHD7FQa9KvXbN4D1KR0BWgxCCoxNrtSBSF8="
+    "version": "2014.12.25",
+    "hash": "sha256-qxTcnqh7jziriMHwos5/YArRYUG2+3nNoYYmFyPo8E0="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index 8e890766cba1..960cbd64c5db 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "Boogie";
-  version = "3.5.4";
+  version = "3.5.5";
 
   src = fetchFromGitHub {
     owner = "boogie-org";
     repo = "boogie";
     tag = "v${version}";
-    hash = "sha256-aTt8lZgGRp+9rFldEJUWlXHosjhRhgj/jfb+N7s1E7I=";
+    hash = "sha256-OuNzxzcoWrDCmUfQNXEif5wIY+L5jql14231m7nNBe4=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
