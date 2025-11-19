From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dediprog-sf100: Use tag attribute
Date: Wed, 19 Nov 2025 08:10:51 +0000
Message-ID: <463118.patch.a3d7d0dce350@nixpkgs.nixlore.dev>
In-Reply-To: <463118@nixpkgs.nixlore.dev>
References: <463118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463118/commits/a3d7d0dce350a3feb7256999c7200b24d596a491
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/de/dediprog-sf100/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dediprog-sf100/package.nix b/pkgs/by-name/de/dediprog-sf100/package.nix
index 957f2110e93a..188fabb21f11 100644
--- a/pkgs/by-name/de/dediprog-sf100/package.nix
+++ b/pkgs/by-name/de/dediprog-sf100/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "DediProgSW";
     repo = "SF100Linux";
-    rev = "V${finalAttrs.dediprogVersion}";
+    tag = "V${finalAttrs.dediprogVersion}";
     hash = finalAttrs.dediprogHash;
   };
 
