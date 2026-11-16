From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readium: 0.10.1 -> 0.11.0
Date: Mon, 16 Nov 2026 17:31:17 +0000
Message-ID: <589103.patch.cee697850cd9@nixpkgs.nixlore.dev>
In-Reply-To: <589103@nixpkgs.nixlore.dev>
References: <589103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589103/commits/cee697850cd918fe53cf1917694a96b4c77f5b74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/readium/package.nix b/pkgs/by-name/re/readium/package.nix
index 2d312ed259d5..8f4a9a422798 100644
--- a/pkgs/by-name/re/readium/package.nix
+++ b/pkgs/by-name/re/readium/package.nix
@@ -6,7 +6,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "readium";
-  version = "0.10.1";
+  version = "0.11.0";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "readium";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1MavPoM84W2mA5wKpxJkfoHLAsiTXapc1aRZ+jnnXvs=";
+    hash = "sha256-1SBc/1lHZWOoudr43U+WIqqjKBHhBN5jm3zqF5wCNE8=";
   };
 
-  vendorHash = "sha256-7hWl7OPqFuEhnIn1oBI8kMcXwkhqTLkOV/NBQUoqqSQ=";
+  vendorHash = "sha256-0DaRZAk38fGHmPskNt/ocCerNEJ0UXB6rWQ4SH3ukVk=";
 
   ldflags = [ "-X=github.com/readium/cli/internal/version.Version=v${finalAttrs.version}" ];
 
