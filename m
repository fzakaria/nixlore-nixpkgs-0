From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garnet: 2.1.8 -> 2.2.4
Date: Mon, 02 Nov 2026 05:37:16 +0000
Message-ID: <582095.patch.b45d748ed5e2@nixpkgs.nixlore.dev>
In-Reply-To: <582095@nixpkgs.nixlore.dev>
References: <582095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582095/commits/b45d748ed5e2cb7b444b4803b3d6e05237758a2c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12e17ab7c54233031abcfe8929acb9f9fb8d58d3)
---
 pkgs/by-name/ga/garnet/deps.json   | 24 ++----------------------
 pkgs/by-name/ga/garnet/package.nix |  4 ++--
 2 files changed, 4 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ga/garnet/deps.json b/pkgs/by-name/ga/garnet/deps.json
index 42438fb9e103..dc15a850a57b 100644
--- a/pkgs/by-name/ga/garnet/deps.json
+++ b/pkgs/by-name/ga/garnet/deps.json
@@ -31,8 +31,8 @@
   },
   {
     "pname": "diskann-garnet",
-    "version": "4.0.4",
-    "hash": "sha256-R1MB/9HGe9clojNjFnfQKsUe7Vf81iuGbo4FQVNf1Uo="
+    "version": "8.0.0",
+    "hash": "sha256-KliiKj8atdH/71Dgh+hK2odKxZuCqUT4/gjX68aBoUY="
   },
   {
     "pname": "KeraLua",
@@ -179,11 +179,6 @@
     "version": "1.8.0",
     "hash": "sha256-ZWVhuw3IRk9rZXkXERhesEET2KMMzHjUH/HDI288WK8="
   },
-  {
-    "pname": "System.Diagnostics.DiagnosticSource",
-    "version": "10.0.5",
-    "hash": "sha256-yVXEbpbQRF+B4oYUJEWUgMUmOvZTFZzK3CWrr9pynVY="
-  },
   {
     "pname": "System.IdentityModel.Tokens.Jwt",
     "version": "8.17.0",
@@ -194,11 +189,6 @@
     "version": "10.0.1",
     "hash": "sha256-k8EHcxnLitXo0CxoDZAxFmUlJJdKZVsZJ2+9zDMYB94="
   },
-  {
-    "pname": "System.IO.Pipelines",
-    "version": "10.0.5",
-    "hash": "sha256-zV+G9x2d3ugEaq7ClmZbMhQe0901hxj0WtleEEglpcE="
-  },
   {
     "pname": "System.Memory.Data",
     "version": "8.0.1",
@@ -213,15 +203,5 @@
     "pname": "System.Security.Cryptography.ProtectedData",
     "version": "4.5.0",
     "hash": "sha256-Z+X1Z2lErLL7Ynt2jFszku6/IgrngO3V1bSfZTBiFIc="
-  },
-  {
-    "pname": "System.Text.Encodings.Web",
-    "version": "10.0.5",
-    "hash": "sha256-8dXorb9rjnaqD8EpGlyHkvKrwgcxZblQdzeLYDdk6lw="
-  },
-  {
-    "pname": "System.Text.Json",
-    "version": "10.0.5",
-    "hash": "sha256-Phy+3UAOvqk8U0yeCSpr4n6H7JjKMTHdrHlV2bZfiUU="
   }
 ]
diff --git a/pkgs/by-name/ga/garnet/package.nix b/pkgs/by-name/ga/garnet/package.nix
index 24cc8022e505..a3fc647bb91e 100644
--- a/pkgs/by-name/ga/garnet/package.nix
+++ b/pkgs/by-name/ga/garnet/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "garnet";
-  version = "2.1.8";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "garnet";
     tag = "v${version}";
-    hash = "sha256-GomncmLVYQamSOMScJVaT0dlwf59cXBJ/0z1Zil11ig=";
+    hash = "sha256-eGB1dZdbaedL+na1r9nYrQALF31qyFhpPhlo10rPHU0=";
   };
 
   projectFile = "main/GarnetServer/GarnetServer.csproj";
