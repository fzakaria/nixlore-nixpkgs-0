From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obelisk: 0.8.1 -> 0.9.1
Date: Mon, 07 Dec 2026 07:32:58 +0000
Message-ID: <598643.patch.aa949181e6f0@nixpkgs.nixlore.dev>
In-Reply-To: <598643@nixpkgs.nixlore.dev>
References: <598643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598643/commits/aa949181e6f0fbced561b075f3c6f81d17ad8aac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obelisk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obelisk/package.nix b/pkgs/by-name/ob/obelisk/package.nix
index 98c6f67cd961..91a941fd78ca 100644
--- a/pkgs/by-name/ob/obelisk/package.nix
+++ b/pkgs/by-name/ob/obelisk/package.nix
@@ -6,13 +6,13 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "obelisk";
-  version = "0.8.1";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "Lelio-Brun";
     repo = "obelisk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JJ8k9/6awKZH87T9Ut8x/hlshiUI6sy2fZtY6x2dIIk=";
+    hash = "sha256-n5FK6ZBItrYFYAIY5hAPT0aV7CqfBZb06YluhbrFF0E=";
   };
 
   strictDeps = true;
