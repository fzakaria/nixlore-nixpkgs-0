From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.60.1 -> 0.62.0
Date: Fri, 21 Nov 2025 17:44:45 +0000
Message-ID: <463820.patch.600b5db5a3ed@nixpkgs.nixlore.dev>
In-Reply-To: <463820@nixpkgs.nixlore.dev>
References: <463820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463820/commits/600b5db5a3ede37fb377a6f0e71e3350f4d971db
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 9a3206d31c11..d37aa14fbed0 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -14,13 +14,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.60.1";
+  version = "0.62.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     tag = "rust-v${finalAttrs.version}";
-    hash = "sha256-VWvSMS7A8xi6n3RLvWphy8caqolYAaB51E9fyVb1ZNI=";
+    hash = "sha256-4lYhjARMPyKL58gjeIgMpz4Ji8tZvbVC2ZBm1MU5kws=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
