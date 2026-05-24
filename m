From: "Hristo Mihaylov" <81749496+hmih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfpgaloader: 1.0.0 -> 1.1.1
Date: Sun, 24 May 2026 08:56:46 +0000
Message-ID: <523570.patch.bf7883acfc7e@nixpkgs.nixlore.dev>
In-Reply-To: <523570@nixpkgs.nixlore.dev>
References: <523570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523570/commits/bf7883acfc7ec10f6aad1c4f2004f75bd9ea38d8
X-GitHub-Login: hmih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek v4 Pro via pi coding agent
---
 pkgs/by-name/op/openfpgaloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openfpgaloader/package.nix b/pkgs/by-name/op/openfpgaloader/package.nix
index 53415b5b8e17..f1e576968184 100644
--- a/pkgs/by-name/op/openfpgaloader/package.nix
+++ b/pkgs/by-name/op/openfpgaloader/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openfpgaloader";
-  version = "1.0.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "trabucayre";
     repo = "openFPGALoader";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GPYYvsMSzgZCU4qaANaP3nTa6ooJ7pjJDIzW0H4juQM=";
+    hash = "sha256-VQM3swGAvuLnqKjjUEXJlQp1nGH9M1ydEKQUV/5xiwM=";
   };
 
   nativeBuildInputs = [
