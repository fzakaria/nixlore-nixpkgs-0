From: "kkllffaa" <68471730+kkllffaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangohud: add mainProgram
Date: Sat, 03 Jan 2026 16:57:54 +0000
Message-ID: <476650.patch.0170545d7d55@nixpkgs.nixlore.dev>
In-Reply-To: <476650@nixpkgs.nixlore.dev>
References: <476650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476650/commits/0170545d7d55cc7d2ec8fa0176804b8c4643f275
X-GitHub-Login: kkllffaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mangohud/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index d8481387503f..767c95770940 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -248,5 +248,6 @@ stdenv.mkDerivation (finalAttrs: {
       kira-bruneau
       zeratax
     ];
+    mainProgram = "mangohud";
   };
 })
