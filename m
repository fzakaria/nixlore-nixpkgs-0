From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/53] hilbish: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:40 +0000
Message-ID: <514908.patch.0728c87cd705@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/0728c87cd70524689e6846ce92430b5627fd0b24
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hilbish/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hilbish/package.nix b/pkgs/by-name/hi/hilbish/package.nix
index 13ddddda91d8..b262d6367f70 100644
--- a/pkgs/by-name/hi/hilbish/package.nix
+++ b/pkgs/by-name/hi/hilbish/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "2.3.4";
 
   src = fetchFromGitHub {
-    owner = "Rosettea";
+    owner = "sammy-ette";
     repo = "Hilbish";
     tag = "v${finalAttrs.version}";
     hash = "sha256-rEBUrDdJBCywuSmsxFLl4+uSwz06km2nztH5aCGcGiE=";
@@ -38,8 +38,8 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Interactive Unix-like shell written in Go";
     mainProgram = "hilbish";
-    changelog = "https://github.com/Rosettea/Hilbish/releases/tag/v${finalAttrs.version}";
-    homepage = "https://github.com/Rosettea/Hilbish";
+    changelog = "https://github.com/sammy-ette/Hilbish/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/sammy-ette/Hilbish";
     maintainers = with lib.maintainers; [ moni ];
     license = lib.licenses.mit;
   };
