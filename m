From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plausible: 3.2.1 -> 3.2.2
Date: Tue, 24 Nov 2026 14:03:19 +0000
Message-ID: <592583.patch.069aaa37032b@nixpkgs.nixlore.dev>
In-Reply-To: <592583@nixpkgs.nixlore.dev>
References: <592583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592583/commits/069aaa37032b925ef11b2f501f940e88f70cafe2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e6f04649002143cb048e39b369a245a86cd7f36)
---
 pkgs/by-name/pl/plausible/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plausible/package.nix b/pkgs/by-name/pl/plausible/package.nix
index 3afdb2a5040c..6af65b649890 100644
--- a/pkgs/by-name/pl/plausible/package.nix
+++ b/pkgs/by-name/pl/plausible/package.nix
@@ -18,14 +18,14 @@
 
 let
   pname = "plausible";
-  version = "3.2.1";
+  version = "3.2.2";
   mixEnv = "ce";
 
   src = fetchFromGitHub {
     owner = "plausible";
     repo = "analytics";
     rev = "v${version}";
-    hash = "sha256-2roIj0s2cybYdGmmJSPJ5Rc1gNunxlYew9JR5xxMv+k=";
+    hash = "sha256-FbNy8kSAHciPHAWQ2uiWCW8ppCqViQe9tEko5wtmtYQ=";
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/assets/package-lock.json
       sed -ie '
