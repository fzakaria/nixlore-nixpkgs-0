From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] d2: set `__structuredAttrs`
Date: Sun, 30 Aug 2026 14:44:02 +0000
Message-ID: <558066.patch.68070694aea2@nixpkgs.nixlore.dev>
In-Reply-To: <558066@nixpkgs.nixlore.dev>
References: <558066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558066/commits/68070694aea23b59744da1a73ea647d28deac3e4
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index 4be41b866941..6fe535dbf1dd 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -22,6 +22,8 @@ buildGoModule (finalAttrs: {
   pname = "d2";
   version = "0.8.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "d2lang";
     repo = "d2";
