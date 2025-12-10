From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android-ota-payload-extractor: add Android team as maintainer
Date: Wed, 10 Dec 2025 14:02:25 +0000
Message-ID: <469601.patch.6122c213bd11@nixpkgs.nixlore.dev>
In-Reply-To: <469601@nixpkgs.nixlore.dev>
References: <469601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469601/commits/6122c213bd11e3b675c548978411898f7e5426a4
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-ota-payload-extractor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/android-ota-payload-extractor/package.nix b/pkgs/by-name/an/android-ota-payload-extractor/package.nix
index d1e5d1080381..1c25caa8a744 100644
--- a/pkgs/by-name/an/android-ota-payload-extractor/package.nix
+++ b/pkgs/by-name/an/android-ota-payload-extractor/package.nix
@@ -27,6 +27,7 @@ buildGoModule (finallAttrs: {
     homepage = "https://github.com/tobyxdd/android-ota-payload-extractor";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthewcroughan ];
+    teams = with lib.teams; [ android ];
     mainProgram = "android-ota-payload-extractor";
   };
 })
