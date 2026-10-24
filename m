From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.libopenexr: fix build
Date: Sat, 24 Oct 2026 20:43:25 +0000
Message-ID: <578491.patch.54d4a9b436b6@nixpkgs.nixlore.dev>
In-Reply-To: <578491@nixpkgs.nixlore.dev>
References: <578491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578491/commits/54d4a9b436b6f365bd5b1f42af9b2775545beee3
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7a23f7e7c917..b1ba87d04ecb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -853,6 +853,10 @@ let
       cargo
       rustc
     ];
+    libopenexr = with pkgs; [
+      cmake
+      pkg-config
+    ];
     llmjson = with pkgs; [
       cargo
       rustc
