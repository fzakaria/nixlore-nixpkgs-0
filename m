From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] instawow: 7.2.4 -> 7.3.0
Date: Tue, 03 Nov 2026 18:33:37 +0000
Message-ID: <582782.patch.e68838025114@nixpkgs.nixlore.dev>
In-Reply-To: <582782@nixpkgs.nixlore.dev>
References: <582782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582782/commits/e688380251144512e850f0d9bfb3bcc5f5241bf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/instawow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/instawow/package.nix b/pkgs/by-name/in/instawow/package.nix
index ca60444cc053..987f2e473272 100644
--- a/pkgs/by-name/in/instawow/package.nix
+++ b/pkgs/by-name/in/instawow/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "instawow";
-  version = "7.2.4";
+  version = "7.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "layday";
     repo = "instawow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nac3BWRvU0UKjNvwPAyklzRKkwtriony6cPns6tqyVk=";
+    hash = "sha256-NJDx1eUj+0Vq61lmR0y8R+H6sV8ajUFIpBrWzw2vATA=";
   };
 
   # No .git dir available in nix build
