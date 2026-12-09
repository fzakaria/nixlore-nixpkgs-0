From: "murdoa" <murdoa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb3: add zstd to wrapper library path
Date: Wed, 09 Dec 2026 13:58:16 +0000
Message-ID: <599842.patch.c77437134705@nixpkgs.nixlore.dev>
In-Reply-To: <599842@nixpkgs.nixlore.dev>
References: <599842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599842/commits/c774371347056e9820692de8db756278c35c0c3e
X-GitHub-Login: murdoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/in/influxdb3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/influxdb3/package.nix b/pkgs/by-name/in/influxdb3/package.nix
index ff0a6cc1d444..543deecd4c0c 100644
--- a/pkgs/by-name/in/influxdb3/package.nix
+++ b/pkgs/by-name/in/influxdb3/package.nix
@@ -66,6 +66,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         lib.makeLibraryPath [
           rust-jemalloc-sys-unprefixed
           python3
+          zstd
         ]
       }
   '';
