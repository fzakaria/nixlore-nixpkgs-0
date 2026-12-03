From: "silenium-dev" <me@silenium-dev.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktor-cli: 0.5.1 -> 0.5.3
Date: Thu, 03 Dec 2026 22:56:14 +0000
Message-ID: <597244.patch.f591c8b41360@nixpkgs.nixlore.dev>
In-Reply-To: <597244@nixpkgs.nixlore.dev>
References: <597244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597244/commits/f591c8b41360675a65618aed79892b96c6aba6e5
X-GitHub-Login: silenium-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: silenium-dev <me@silenium-dev.net>
---
 pkgs/by-name/kt/ktor-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kt/ktor-cli/package.nix b/pkgs/by-name/kt/ktor-cli/package.nix
index dc33f0e6303a..165ab2f50456 100644
--- a/pkgs/by-name/kt/ktor-cli/package.nix
+++ b/pkgs/by-name/kt/ktor-cli/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "ktor-cli";
-  version = "0.5.1";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "ktorio";
