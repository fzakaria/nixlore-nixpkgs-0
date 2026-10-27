From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack-link: 0.2.8 -> 0.2.9
Date: Tue, 27 Oct 2026 00:51:19 +0000
Message-ID: <579469.patch.442c75629f1e@nixpkgs.nixlore.dev>
In-Reply-To: <579469@nixpkgs.nixlore.dev>
References: <579469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579469/commits/442c75629f1ef00af08d9755d1efc9d7b3c7e25b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jack-link/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jack-link/package.nix b/pkgs/by-name/ja/jack-link/package.nix
index 6c014c6d2dfa..fe283986de4c 100644
--- a/pkgs/by-name/ja/jack-link/package.nix
+++ b/pkgs/by-name/ja/jack-link/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jack-link";
-  version = "0.2.8";
+  version = "0.2.9";
 
   src = fetchFromGitHub {
     owner = "rncbc";
     repo = "jack_link";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tEUYq8YF+VDBq8q/d43xg7rzduEzozWKdZqJB1zMqPU=";
+    hash = "sha256-7E5z9GdOxTLxmfvZ+ssoN18v2az04RJ8SXDTkpS9ptk=";
     fetchSubmodules = true;
   };
 
