From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davis: 5.6.3 -> 5.6.4
Date: Mon, 07 Dec 2026 20:07:30 +0000
Message-ID: <598905.patch.5206530ff6fe@nixpkgs.nixlore.dev>
In-Reply-To: <598905@nixpkgs.nixlore.dev>
References: <598905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598905/commits/5206530ff6fefe4a0dbc425817547bffd46a2cf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
index 82248f2bf2f1..706033d7628a 100644
--- a/pkgs/by-name/da/davis/package.nix
+++ b/pkgs/by-name/da/davis/package.nix
@@ -7,17 +7,17 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "davis";
-  version = "5.6.3";
+  version = "5.6.4";
 
   src = fetchFromGitHub {
     owner = "tchapi";
     repo = "davis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EoonK/8pGuFOvjDWnlDxznKjbKmPZGKD9LJoSiouAZk=";
+    hash = "sha256-sPOSqNh0iDXEg99gaUE6acGX1x6CeiWmX4Gm/44D1Z0=";
   };
 
   composerNoPlugins = false;
-  vendorHash = "sha256-gzC2jI6kKYvI7IDiUZvXWcN4jmPXzGOInEAt8qeaLGE=";
+  vendorHash = "sha256-KNe7i5aIlMLbvDjRtukW359LLiYPP+o1IOEuFP81sLg=";
 
   postInstall = ''
     chmod -R u+w $out/share
