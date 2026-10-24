From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ghidra-extensions.findcrypt: 3.1.10 -> 3.1.11
Date: Sat, 24 Oct 2026 06:40:17 +0000
Message-ID: <578183.patch.448ca76f342f@nixpkgs.nixlore.dev>
In-Reply-To: <578183@nixpkgs.nixlore.dev>
References: <578183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578183/commits/448ca76f342f99320f513c87a6554b4fc8bd139c
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/antoniovazquezblanco/GhidraFindcrypt/releases/tag/v3.1.11
* https://github.com/antoniovazquezblanco/GhidraFindcrypt/compare/v3.1.10...v3.1.11

Supersedes: #579070
---
 pkgs/tools/security/ghidra/extensions/findcrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix b/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix
index f3c1ae8269c0..7b27677b1223 100644
--- a/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix
@@ -5,13 +5,13 @@
 }:
 buildGhidraExtension (finalAttrs: {
   pname = "findcrypt";
-  version = "3.1.10";
+  version = "3.1.11";
 
   src = fetchFromGitHub {
     owner = "antoniovazquezblanco";
     repo = "GhidraFindcrypt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TWC6C4uxlYw9D5iHrFOuR0FmjMo5jhCg0A5y8hPv/to=";
+    hash = "sha256-3bg/2UkSS2wCcC9GRDBKfAUNn9jcQIcNHxKsIyFGZQo=";
   };
 
   meta = {
