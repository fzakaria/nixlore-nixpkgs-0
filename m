From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapgoose: 0.5.3 -> 0.5.5
Date: Thu, 03 Sep 2026 01:06:43 +0000
Message-ID: <559338.patch.c4a9841bfc1a@nixpkgs.nixlore.dev>
In-Reply-To: <559338@nixpkgs.nixlore.dev>
References: <559338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559338/commits/c4a9841bfc1ad898ff585d584780a6404b8864a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapgoose/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imapgoose/package.nix b/pkgs/by-name/im/imapgoose/package.nix
index 75eb104646aa..e89ebd2b5fad 100644
--- a/pkgs/by-name/im/imapgoose/package.nix
+++ b/pkgs/by-name/im/imapgoose/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule rec {
   pname = "imapgoose";
-  version = "0.5.3";
+  version = "0.5.5";
 
   src = fetchFromSourcehut {
     owner = "~whynothugo";
     repo = "ImapGoose";
     tag = "v${version}";
-    hash = "sha256-koNf75sK3jd/gkUWm+pgbORuZGYBjsNCvQikjLAOvnU=";
+    hash = "sha256-/Z5kPEcrnhl2s5yertbMszlV9CcHjydrBz4Ru/N3BoU=";
   };
 
   vendorHash = "sha256-PY6m92/8bzbYjkGvbNtL1W9sMayjPOyWVvJPwKAnLc8=";
