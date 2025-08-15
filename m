From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nextcloud31Packages.apps.memories: 7.5.2 -> 7.6.1
Date: Fri, 15 Aug 2025 16:04:58 +0000
Message-ID: <434008.patch.d5a08aabc130@nixpkgs.nixlore.dev>
In-Reply-To: <434008@nixpkgs.nixlore.dev>
References: <434008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434008/commits/d5a08aabc130a8c0fa62ad7ed3bcdb6a69764e69
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 40cb08d277c2..c76064fb59b5 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -15,9 +15,9 @@ let
   latestVersionForNc = {
     "31" = latestVersionForNc."30";
     "30" = {
-      version = "7.5.2";
-      appHash = "sha256-BfxJDCGsiRJrZWkNJSQF3rSFm/G3zzQn7C6DCETSzw4=";
-      srcHash = "sha256-imBO/64NW5MiozpufbMRcTI9WCaN8grnHlVo+fsUNlU=";
+      version = "7.6.1";
+      appHash = "sha256-uRZBTwhdNr3OUw021WvTnEBcLd49EQbVr9bvU97zblc=";
+      srcHash = "sha256-eKvdv3ng4YwPmFu7eapYvD8A2cliryAhPf6NDBJjX6c=";
     };
   };
   currentVersionInfo =
