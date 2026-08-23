From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] httpx: add __structuredAttrs
Date: Sun, 23 Aug 2026 08:41:20 +0000
Message-ID: <555675.patch.3e510995b06a@nixpkgs.nixlore.dev>
In-Reply-To: <555675@nixpkgs.nixlore.dev>
References: <555675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555675/commits/3e510995b06a6d136cd8276546046f5de6c90f80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ht/httpx/package.nix b/pkgs/by-name/ht/httpx/package.nix
index 0b6a6407f26e..322975926d8c 100644
--- a/pkgs/by-name/ht/httpx/package.nix
+++ b/pkgs/by-name/ht/httpx/package.nix
@@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "httpx";
   version = "1.10.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "httpx";
