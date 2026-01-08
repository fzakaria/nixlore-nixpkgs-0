From: "Juan Lago" <juanparati@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] humanshell: init at 1.0.3
Date: Thu, 08 Jan 2026 11:19:44 +0000
Message-ID: <478044.patch.38932574e317@nixpkgs.nixlore.dev>
In-Reply-To: <478044@nixpkgs.nixlore.dev>
References: <478044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478044/commits/38932574e317ef5b14adc5a278f9dafb448d0234
X-GitHub-Login: juanparati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/by-name/hu/humanshell/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/humanshell/package.nix b/pkgs/by-name/hu/humanshell/package.nix
index a0a0913956dd..597bdea50ae7 100644
--- a/pkgs/by-name/hu/humanshell/package.nix
+++ b/pkgs/by-name/hu/humanshell/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "juanparati";
     repo = "humanshell";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-RoH9tXgefL4woXmKrXCX19O4iVWQvgi23r4UsG6ysFc=";
   };
 
