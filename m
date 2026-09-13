From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/39] unsure: remove redundant strictDeps
Date: Sun, 13 Sep 2026 16:10:59 +0000
Message-ID: <562933.patch.dc2498c9fbac@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/dc2498c9fbac7044825f577204e7ee4309d20dea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsure/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
index c77d98773fe2..48d16a4af9eb 100644
--- a/pkgs/by-name/un/unsure/package.nix
+++ b/pkgs/by-name/un/unsure/package.nix
@@ -8,8 +8,6 @@ buildDartApplication (finalAttrs: {
   pname = "unsure";
   version = "0.5.0-unstable-2026-11-12";
 
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "filiph";
     repo = "unsure";
