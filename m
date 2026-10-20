From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] rPackages.libopenexr: fix build
Date: Tue, 20 Oct 2026 12:02:59 +0000
Message-ID: <576371.patch.54d4a9b436b6@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/54d4a9b436b6f365bd5b1f42af9b2775545beee3
X-GitHub-Login: jbedo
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
