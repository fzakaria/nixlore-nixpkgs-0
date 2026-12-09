From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatekeeper: 3.23.1 -> 3.24.0
Date: Wed, 09 Dec 2026 21:19:02 +0000
Message-ID: <600028.patch.b4eaf299b1a7@nixpkgs.nixlore.dev>
In-Reply-To: <600028@nixpkgs.nixlore.dev>
References: <600028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600028/commits/b4eaf299b1a7edfc3df0fcee44825cb645197539
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gatekeeper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gatekeeper/package.nix b/pkgs/by-name/ga/gatekeeper/package.nix
index f9f8dbd9ecab..df3bccadb9d8 100644
--- a/pkgs/by-name/ga/gatekeeper/package.nix
+++ b/pkgs/by-name/ga/gatekeeper/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gatekeeper";
-  version = "3.23.1";
+  version = "3.24.0";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "gatekeeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fLhZzmblWBMFvrrcVl/GI0z+wcbyTMnQnz9+ySoqOyU=";
+    hash = "sha256-FwoFeJMybvfebRmyTIarngErc1ecncTfps7r7HlfK8g=";
   };
 
-  vendorHash = "sha256-9AhVxJmZsekAR4M0xWYMYBCP1Ue9OWS4lGVa89zqnN4=";
+  vendorHash = "sha256-tkwFk8Bv19CYgnNh9TOXhLpPGZOOWoYU2jeT/ZIoYn8=";
 
   nativeBuildInputs = [
     installShellFiles
