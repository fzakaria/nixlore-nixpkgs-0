From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] eternal-terminal: specify meta.cpeParts
Date: Fri, 02 Oct 2026 14:05:33 +0000
Message-ID: <569461.patch.63da9f765d8c@nixpkgs.nixlore.dev>
In-Reply-To: <569461@nixpkgs.nixlore.dev>
References: <569461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569461/commits/63da9f765d8cbbfd250ce92e5b62fc45b7ceb283
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/eternal-terminal/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index dcb6652a2840..bcf7ad29f622 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -149,5 +149,11 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "et";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    identifiers.cpeParts = {
+      vendor = "eternal_terminal_project";
+      product = "eternal_terminal";
+      version = finalAttrs.version;
+      update = "*";
+    };
   };
 })
