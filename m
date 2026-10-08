From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/48] rhttp: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:35 +0000
Message-ID: <571819.patch.97e175802c73@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/97e175802c732ad1ec0e1a4dccadf3f1f3f74d73
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhttp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/rh/rhttp/package.nix b/pkgs/by-name/rh/rhttp/package.nix
index d433cc931fb0..bbc08a125574 100644
--- a/pkgs/by-name/rh/rhttp/package.nix
+++ b/pkgs/by-name/rh/rhttp/package.nix
@@ -8,7 +8,6 @@ buildGoModule {
   version = "0-unstable-2024-04-28";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "1buran";
