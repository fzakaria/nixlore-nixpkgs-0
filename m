From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discordchatexporter-cli: 2.47.3 -> 2.48
Date: Thu, 27 Aug 2026 19:46:49 +0000
Message-ID: <557144.patch.8a01d52436cb@nixpkgs.nixlore.dev>
In-Reply-To: <557144@nixpkgs.nixlore.dev>
References: <557144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557144/commits/8a01d52436cbf821ea0991b1f9d6b4c845edacda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../di/discordchatexporter-cli/deps.json      | 34 ++++++++++++-------
 .../di/discordchatexporter-cli/package.nix    |  4 +--
 2 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/di/discordchatexporter-cli/deps.json b/pkgs/by-name/di/discordchatexporter-cli/deps.json
index 736251ff7c3d..da865e8018d2 100644
--- a/pkgs/by-name/di/discordchatexporter-cli/deps.json
+++ b/pkgs/by-name/di/discordchatexporter-cli/deps.json
@@ -9,6 +9,11 @@
     "version": "1.4.0",
     "hash": "sha256-xHpoMkhYSj7ejeMmI2e7ygef84QGZhttPjYOnLjITd0="
   },
+  {
+    "pname": "AngleSharp",
+    "version": "1.7.0",
+    "hash": "sha256-ltWbyN4Bb993PayYfWQmTLpaPR+8Gf11NrkuLLKMqNU="
+  },
   {
     "pname": "AsyncKeyedLock",
     "version": "8.0.2",
@@ -21,8 +26,8 @@
   },
   {
     "pname": "CSharpier.MsBuild",
-    "version": "1.2.6",
-    "hash": "sha256-jvY05AmHK0MO9cbSTwAvAXf4urL+6Df2ug4IKwcleDw="
+    "version": "1.3.0",
+    "hash": "sha256-9nnms3N8g4Te+iLv6pzsY54P073QoFb8RuY4xDNTriM="
   },
   {
     "pname": "Deorcify",
@@ -39,20 +44,25 @@
     "version": "1.2.0",
     "hash": "sha256-vhuDDUSzDS5u9dfup0qk6j7Vc9i8Wyo7dBivpVaEpDw="
   },
+  {
+    "pname": "JsonExtensions",
+    "version": "1.2.3",
+    "hash": "sha256-uG6sXxl6j95ouRtZzY1MMiNhjhLEmvK64K8rUHP36fQ="
+  },
   {
     "pname": "Polly",
-    "version": "8.6.6",
-    "hash": "sha256-0BrOttCw+HQYB24Y2uMy2vo0P5/txUlhELC8FlyLKps="
+    "version": "8.7.0",
+    "hash": "sha256-iMNusWW+4nuIvkNLUaoru23Roe9vpC140TOIHbLvewE="
   },
   {
     "pname": "Polly.Core",
-    "version": "8.6.6",
-    "hash": "sha256-y6/a4OWrUlRfe0J8qdhBRmYRDi6K2y+kwhEVCIUOjvU="
+    "version": "8.7.0",
+    "hash": "sha256-1AT4Xym9hn2Awgul9WErwXk2bBPN58P9XfRExrIPItg="
   },
   {
     "pname": "PowerKit",
-    "version": "2.0.1",
-    "hash": "sha256-mqXd34gelLM26cAlHCBWOkAhyVlzrRKr2NH2kiGf8qk="
+    "version": "2.3.1",
+    "hash": "sha256-Q1na4zSVLvs86XMwnndXIllDswt8c+uLNucgU+vvC0A="
   },
   {
     "pname": "RazorBlade",
@@ -61,13 +71,13 @@
   },
   {
     "pname": "Spectre.Console",
-    "version": "0.55.2",
-    "hash": "sha256-PmvyqWWej8pT0X/J80Yr9ClMoO96zq7QlJme8AuQ6Tc="
+    "version": "0.57.2",
+    "hash": "sha256-ORLa6NVkaski0XYP4Mg+BtxO7kuIZNOOGFG1uJHrwww="
   },
   {
     "pname": "Spectre.Console.Ansi",
-    "version": "0.55.2",
-    "hash": "sha256-ha2TNW1IOgtkr1NUEs6sSlN6t+hwCEccUUiCGwEen9U="
+    "version": "0.57.2",
+    "hash": "sha256-pL8hSDbW0Cy9jpr9HKsfUPzY1WvWP7l0VndwpxHWjCw="
   },
   {
     "pname": "Superpower",
diff --git a/pkgs/by-name/di/discordchatexporter-cli/package.nix b/pkgs/by-name/di/discordchatexporter-cli/package.nix
index 846d82ac1b47..9f1d6f6252da 100644
--- a/pkgs/by-name/di/discordchatexporter-cli/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "discordchatexporter-cli";
-  version = "2.47.3";
+  version = "2.48";
 
   src = fetchFromGitHub {
     owner = "tyrrrz";
     repo = "discordchatexporter";
     tag = finalAttrs.version;
-    hash = "sha256-B/2krGBYp/6qgINRyX/38tHlEy9JxmQMAIPsDNjZF5k=";
+    hash = "sha256-8t9T5H2ELoduvvHpxhNbVkjlx18T4dG7Vtuj935ysAo=";
   };
 
   projectFile = "DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj";
