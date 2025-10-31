From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-10-30 -> 0-unstable-2025-10-31
Date: Fri, 31 Oct 2025 17:13:19 +0000
Message-ID: <457309.patch.7a19eee1bec7@nixpkgs.nixlore.dev>
In-Reply-To: <457309@nixpkgs.nixlore.dev>
References: <457309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457309/commits/7a19eee1bec729b87e5a563f9187c18b3b3eaa1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index edcb0195cebd..b412839c20ee 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0-unstable-2025-10-30";
+  version = "0-unstable-2025-10-31";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "b97ee9233088cb71668ee91a679d41b36ffae312";
-    hash = "sha256-uN9hCqzELCpOLRtNqp5M/80pHqo2zmdXXfnqVqdIAjY=";
+    rev = "91a03818a6eb45508d042c91cb4cf21a331296f1";
+    hash = "sha256-cjyGeTLfv8CpW8OuyPDG3KKYJ6N7u2EUhMFTGTGOIPM=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
