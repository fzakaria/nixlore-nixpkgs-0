From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] bazaar: update src.owner to reflect moved repo
Date: Wed, 25 Feb 2026 02:44:12 +0000
Message-ID: <493892.patch.53d6eeb434ee@nixpkgs.nixlore.dev>
In-Reply-To: <493892@nixpkgs.nixlore.dev>
References: <493892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493892/commits/53d6eeb434ee5f92bbba91ca51622fce47cc29cc
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazaar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index d520e1896418..784d06ce4ccf 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.7.15";
 
   src = fetchFromGitHub {
-    owner = "kolunmi";
+    owner = "bazaar-org";
     repo = "bazaar";
     tag = "v${finalAttrs.version}";
     hash = "sha256-+52W2iU8rdzN4cCxjkKe80qAbvyeqkvDYRRIiBB5yCg=";
