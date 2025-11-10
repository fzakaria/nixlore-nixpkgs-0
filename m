From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drupal: 11.2.5 -> 11.3.0-alpha1
Date: Mon, 10 Nov 2025 05:01:36 +0000
Message-ID: <460253.patch.972ff067573a@nixpkgs.nixlore.dev>
In-Reply-To: <460253@nixpkgs.nixlore.dev>
References: <460253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460253/commits/972ff067573a741a80ecb1175c358fdb9f47a1cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drupal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index 564daab0fecf..37ada89d92cb 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -8,17 +8,17 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "drupal";
-  version = "11.2.5";
+  version = "11.3.0-alpha1";
 
   src = fetchFromGitLab {
     domain = "git.drupalcode.org";
     owner = "project";
     repo = "drupal";
     tag = finalAttrs.version;
-    hash = "sha256-y6oKz9ldj1jP6VYIzw0iqVQM5bMOY5UOj7Yf2rUk2fc=";
+    hash = "sha256-j4hD5b5+xW//BgWAAAxb2KnkX1qwEUn9kg+4R//ublI=";
   };
 
-  vendorHash = "sha256-sBzh772IRZ1e84s6iBsTHPK2qdtMP91UqHYpLIofqwM=";
+  vendorHash = "sha256-eY0/i/OTONQZQzUiIx+IkC8s6vs1uVZvYxQmeqwQab0=";
   composerNoPlugins = false;
 
   passthru = {
