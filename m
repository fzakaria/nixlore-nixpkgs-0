From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel-buildtools: 10.2.0 -> 10.3.0
Date: Fri, 11 Dec 2026 02:02:12 +0000
Message-ID: <600587.patch.524869bfc6af@nixpkgs.nixlore.dev>
In-Reply-To: <600587@nixpkgs.nixlore.dev>
References: <600587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600587/commits/524869bfc6af3a6b9aca1d64090eb5f68b6f39ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel-buildtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bazel-buildtools/package.nix b/pkgs/by-name/ba/bazel-buildtools/package.nix
index a1467ff748ff..e679d8fd374f 100644
--- a/pkgs/by-name/ba/bazel-buildtools/package.nix
+++ b/pkgs/by-name/ba/bazel-buildtools/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "bazel-buildtools";
-  version = "10.2.0";
+  version = "10.3.0";
 
   src = fetchFromGitHub {
     owner = "bazel-contrib";
     repo = "buildtools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pnzvuerzKSxF++GeceGOzGgx0nQjAAKCj9fnjW1EIIE=";
+    hash = "sha256-N+iRkuHmH507d1D0/QE1XFQqvL2143puwSmRtuR6pRU=";
   };
 
-  vendorHash = "sha256-N8mmt5P+hL0WzxLrVwEywSh9BAMZj2s2WzwNoB4o4bU=";
+  vendorHash = "sha256-07QMfTOFtvoHojlHg/zDONcjfHefYAzGxklXPxbjwGE=";
 
   preBuild = ''
     rm -r warn/docs
