From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/51] paperclip: select verified gateway cancellation repair
Date: Sat, 26 Sep 2026 21:00:57 +0000
Message-ID: <567242.patch.5a4bda16fa7b@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/5a4bda16fa7bea1bdcb06abcb80d49445aee8cb6
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin the published controller-signal cancellation repair and restored release-check coverage. Preserve the package VM stop acknowledgement assertions and route realization through hosted PR review.
---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index af58757f50f6..39f1034e02b1 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "ab7ab21addba77e4552044ad556d0a73bebdfd7d";
-    hash = "sha256-/nma6Hx9ygYeBkpZrL2oONoIJFQJvXCxfSjCGZ6avcU=";
+    rev = "1d156b4624dfba80e6f3275f7ea55ab0e7aa24bd";
+    hash = "sha256-42T3K78bY4kAulBC/C09nFhr+Mab9GhWPTFKfyci6EE=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
