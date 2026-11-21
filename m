From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-rss-feed-full: 2.0.0 -> 3.0.0
Date: Sat, 21 Nov 2026 14:03:23 +0000
Message-ID: <591332.patch.b8635aa5e677@nixpkgs.nixlore.dev>
In-Reply-To: <591332@nixpkgs.nixlore.dev>
References: <591332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591332/commits/b8635aa5e6778c501eed6fdfeb8937c9ca884950
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
index 676585ef6255..6c9bb9f1ef4a 100644
--- a/pkgs/by-name/md/mdbook-rss-feed/package.nix
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -14,17 +14,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-rss-feed";
-  version = "2.0.0";
+  version = "3.0.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "saylesss88";
     repo = "mdbook-rss-feed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1NQ9prk+MvTj7vMJelCfHhs/0/HiHk0/tQURPVjtYh4=";
+    hash = "sha256-fE7yd53pmaloOEcpCGnsHhBfosAnvU6GcMs94DY1rRo=";
   };
 
-  cargoHash = "sha256-4qZQ2EH+GBb08GwNnTDAZsjVK6EPKUqL/+wrMH88D4c=";
+  cargoHash = "sha256-n+E8vrOiz3p7r7X1aJBOHKD0ZxQwWiAhSZIuzg5b9GE=";
 
   inherit buildFeatures;
 
