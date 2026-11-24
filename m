From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu-lazer: update hash and deps
Date: Tue, 24 Nov 2026 09:02:54 +0000
Message-ID: <592494.patch.14b721d12417@nixpkgs.nixlore.dev>
In-Reply-To: <592494@nixpkgs.nixlore.dev>
References: <592494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592494/commits/14b721d12417d82e0421f10bb182acdb56302213
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91f5631342820488814426a64a2de17f2f14609d)
---
 pkgs/by-name/os/osu-lazer/deps.json   | 4 ++--
 pkgs/by-name/os/osu-lazer/package.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/deps.json b/pkgs/by-name/os/osu-lazer/deps.json
index bc60e67c3dab..80811855d419 100644
--- a/pkgs/by-name/os/osu-lazer/deps.json
+++ b/pkgs/by-name/os/osu-lazer/deps.json
@@ -581,8 +581,8 @@
   },
   {
     "pname": "ppy.osu.Framework",
-    "version": "2026.1114.0",
-    "hash": "sha256-9nenN7IEbGakG5pqCfAIoADb1HOEg1nXCtE8HukLIcI="
+    "version": "2026.1117.0",
+    "hash": "sha256-cDR4v4stghD8Q3g7v+aULDAGcpVk0Eme/mjsP1ISfNk="
   },
   {
     "pname": "ppy.osu.Framework.NativeLibs",
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 47291f8e97f9..9a18e53f74f9 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -29,7 +29,7 @@ buildDotnetModule (finalAttrs: {
     owner = "ppy";
     repo = "osu";
     tag = "${finalAttrs.version}-lazer";
-    hash = "sha256-1sjKtCkcXc1LOT/E1/cCbTiyl3hn+tO4U0sNHawVAuo=";
+    hash = "sha256-x8u0y/iGhEDbAv0Ay8UcN4rZxLSeb4JeUvEXUr/DdnE=";
   };
 
   projectFile = "osu.Desktop/osu.Desktop.csproj";
