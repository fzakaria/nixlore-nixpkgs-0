From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustcast: mark as vulnerable Rust cast is unmaintained upstream, For more info see: https://github.com/MystikoLab/rustcast/commit/5934e47366a4b9d63d0291fd36ab7cb023564801
Date: Tue, 29 Sep 2026 11:24:17 +0000
Message-ID: <568225.patch.2f8a053ab773@nixpkgs.nixlore.dev>
In-Reply-To: <568225@nixpkgs.nixlore.dev>
References: <568225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568225/commits/2f8a053ab773d7be7f83e0c857d7dcda3ec66881
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustcast/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/rustcast/package.nix b/pkgs/by-name/ru/rustcast/package.nix
index eb58cd847704..e5b1369b9c2e 100644
--- a/pkgs/by-name/ru/rustcast/package.nix
+++ b/pkgs/by-name/ru/rustcast/package.nix
@@ -31,5 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ eveeifyeve ];
+    knownVulnerabilities = [
+      ''
+        'rustcast' is unmaintained upstream, Migrate to 'vicinae', if possible
+        For more info see https://github.com/MystikoLab/rustcast/commit/5934e47366a4b9d63d0291fd36ab7cb023564801
+      ''
+    ];
   };
 })
