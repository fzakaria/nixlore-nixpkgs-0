From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] skewrun: fix changelog entry
Date: Sat, 25 Jul 2026 21:40:53 +0000
Message-ID: <545770.patch.789f25371ac8@nixpkgs.nixlore.dev>
In-Reply-To: <545770@nixpkgs.nixlore.dev>
References: <545770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545770/commits/789f25371ac85f702695c714be149310f240c6cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skewrun/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/skewrun/package.nix b/pkgs/by-name/sk/skewrun/package.nix
index d5372c2feb9b..237e9ff56fc2 100644
--- a/pkgs/by-name/sk/skewrun/package.nix
+++ b/pkgs/by-name/sk/skewrun/package.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Active Directory time discovery toolkit";
     homepage = "https://github.com/JVBotelho/skewrun";
-    changelog = "https://github.com/JVBotelho/skewrun/releases/tag/v${finalAttrs.src.tag}";
+    changelog = "https://github.com/JVBotelho/skewrun/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "skewrun";
