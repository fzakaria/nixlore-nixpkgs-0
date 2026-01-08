From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghi: remove unused argument
Date: Thu, 08 Jan 2026 22:57:31 +0000
Message-ID: <478221.patch.8442f5f56639@nixpkgs.nixlore.dev>
In-Reply-To: <478221@nixpkgs.nixlore.dev>
References: <478221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478221/commits/8442f5f56639a2ce48ff1fbfb492e01f73a0f0d3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghi/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghi/package.nix b/pkgs/by-name/gh/ghi/package.nix
index a26fbbf47c84..48b77ecff925 100644
--- a/pkgs/by-name/gh/ghi/package.nix
+++ b/pkgs/by-name/gh/ghi/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   makeWrapper,
   bundlerEnv,
-  tree,
 }:
 let
   version = "1.2.1";
