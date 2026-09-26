From: "Subham Roy" <subhamroy.10000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptvnator: 0.23.0 -> 0.24.0
Date: Sat, 26 Sep 2026 06:42:12 +0000
Message-ID: <567073.patch.15752e2321da@nixpkgs.nixlore.dev>
In-Reply-To: <567073@nixpkgs.nixlore.dev>
References: <567073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567073/commits/15752e2321dab4a33d204787e389bc061ce98727
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/4gray/iptvnator/blob/v0.24.0/CHANGELOG.md
Assisted-by: pi (deepseek/deepseek-v4.1-flash)
---
 pkgs/by-name/ip/iptvnator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
index f842b373bcc0..6ccc051e8c1b 100644
--- a/pkgs/by-name/ip/iptvnator/package.nix
+++ b/pkgs/by-name/ip/iptvnator/package.nix
@@ -17,20 +17,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iptvnator";
-  version = "0.23.0";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "4gray";
     repo = "iptvnator";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JHEiazpC4rbbUELn7m2koVFXr6XzNJCCZt/s+AVtc24=";
+    hash = "sha256-WcWvMBpJWrQsqvI40YOocS1seEXyiGkXwH9RiTdTVog=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-Gs10M9mejtfKf/uBw+ojx726EMBRWQGByUQvjrUu3PM=";
+    hash = "sha256-7Z6TyZ0krE/0okcURf8sVVO//4xxMj/11EZKS0IwNns=";
   };
 
   __structuredAttrs = true;
