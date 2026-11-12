From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] webhook: use tag and hash instead of rev and sha256
Date: Thu, 12 Nov 2026 17:32:16 +0000
Message-ID: <587276.patch.4f8caaed6cc0@nixpkgs.nixlore.dev>
In-Reply-To: <587276@nixpkgs.nixlore.dev>
References: <587276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587276/commits/4f8caaed6cc0ae27db665654c468156f05119d1c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webhook/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webhook/package.nix b/pkgs/by-name/we/webhook/package.nix
index aa95463857ed..fc57f22df329 100644
--- a/pkgs/by-name/we/webhook/package.nix
+++ b/pkgs/by-name/we/webhook/package.nix
@@ -12,8 +12,8 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "adnanh";
     repo = "webhook";
-    rev = finalAttrs.version;
-    sha256 = "sha256-P+uLVv0YMlTXrbWVapXRXc+VvQZxUiimLG0EX9tDxpM=";
+    tag = finalAttrs.version;
+    hash = "sha256-P+uLVv0YMlTXrbWVapXRXc+VvQZxUiimLG0EX9tDxpM=";
   };
 
   vendorHash = null;
