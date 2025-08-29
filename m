From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audit: 4.1.1-unstable-2025-08-01 -> 4.1.1
Date: Fri, 29 Aug 2025 22:04:56 +0000
Message-ID: <438400.patch.3f47a5efccf9@nixpkgs.nixlore.dev>
In-Reply-To: <438400@nixpkgs.nixlore.dev>
References: <438400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438400/commits/3f47a5efccf9a57ca7b0979904a1c26f179860ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index e33b1116c061..d6428f993175 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -23,7 +23,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "audit";
-  version = "4.1.1-unstable-2025-08-01";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "linux-audit";
