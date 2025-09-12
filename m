From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moq: 0.5.3 -> 0.6.0
Date: Fri, 12 Sep 2025 04:01:34 +0000
Message-ID: <442268.patch.c59efb6edafb@nixpkgs.nixlore.dev>
In-Reply-To: <442268@nixpkgs.nixlore.dev>
References: <442268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442268/commits/c59efb6edafbdfb26a7b539faa6957cfa8c76307
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moq/package.nix b/pkgs/by-name/mo/moq/package.nix
index dcd5dfcd5266..4ad342ffb995 100644
--- a/pkgs/by-name/mo/moq/package.nix
+++ b/pkgs/by-name/mo/moq/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "moq";
-  version = "0.5.3";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "matryer";
     repo = "moq";
     rev = "v${version}";
-    sha256 = "sha256-Yk0lGu6wHF5OBFx/yZPJr3h3DVMvyBV8pi5eSxl7hpw=";
+    sha256 = "sha256-veAfQ9dFt6s6xQace0nkcbAirl98UekJx+0qPHnQVGg=";
   };
 
   vendorHash = "sha256-Mwx2Z2oVFepNr911zERuoM79NlpXu13pVpXPJox86BA=";
