From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autosuspend: 8.0.0 -> 9.0.0
Date: Thu, 07 Aug 2025 21:29:07 +0000
Message-ID: <431847.patch.444831ea24b2@nixpkgs.nixlore.dev>
In-Reply-To: <431847@nixpkgs.nixlore.dev>
References: <431847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431847/commits/444831ea24b2bcfa0c7a46581779fd8273de3fd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autosuspend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
index de1f824d1840..c8208b263d1c 100644
--- a/pkgs/by-name/au/autosuspend/package.nix
+++ b/pkgs/by-name/au/autosuspend/package.nix
@@ -7,16 +7,16 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "autosuspend";
-  version = "8.0.0";
+  version = "9.0.0";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.10";
+  disabled = python3.pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "languitar";
     repo = "autosuspend";
     tag = "v${version}";
-    hash = "sha256-ikFZTSYWjl0QGvVAlcMVANCTwcxWN5fkrcK4iQ/QFok=";
+    hash = "sha256-JOH4QzoiLR1Pp/RVz0nrLxjQw92pDxXTu414jbpCMqk=";
   };
 
   build-system = with python3.pkgs; [
