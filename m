From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdovi: enable structuredAttrs
Date: Sat, 17 Oct 2026 01:45:46 +0000
Message-ID: <575074.patch.0f3158ab3d96@nixpkgs.nixlore.dev>
In-Reply-To: <575074@nixpkgs.nixlore.dev>
References: <575074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575074/commits/0f3158ab3d967154a270bcd26de3f3144761aa98
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdovi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libdovi/package.nix b/pkgs/by-name/li/libdovi/package.nix
index f2e13c03c5c2..f690d34b5872 100644
--- a/pkgs/by-name/li/libdovi/package.nix
+++ b/pkgs/by-name/li/libdovi/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libdovi";
   version = "3.3.1";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
     pname = "dolby_vision";
     inherit (finalAttrs) version;
